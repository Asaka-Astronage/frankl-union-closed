module

public import Best
public import LowStrategy
public import Mass
public import Transport
public import PrimalSlots

@[expose] public section

namespace Frankl.Reduction
open Finset GridRounding Frankl.Order History
noncomputable section
abbrev Stage := Fin 4
abbrev Later := Fin 3

variable {n : ℕ} {Ω : Type*} [Fintype Ω]
structure Scene (p : Law Ω) (A : Ω → Finset (Fin n)) where
  H : Finset (Fin n)
  M : List (Fin n)
  L : List (Fin n)
  cover : finish (finish H M) L=univ
  middle : Reads (fun P i => 9/100 < input p A P i ∧ input p A P i ≤ 38/100) H M
  low : Reads (fun P i => input p A P i ≤ 9/100) (finish H M) L
  high : ∀ i∈H, ∀ P⊆H, i∉P → 38/100 < input p A P i
  absentMean : ∀ i, 615538/10^6 ≤ p.mean (Law.indicator ∘ bit A i)

structure Source (p : Law Ω) (A : Ω → Finset (Fin n)) where
  F : Finset (Finset (Fin n))
  closed : Closed F
  hasMember : F.Nonempty
  inF : ∀ a, A a∈F
  uniformH : (state p A univ).entropy=Real.log F.card
  logpos : 0<Real.log F.card

theorem make_scene (p : Law Ω) (A : Ω → Finset (Fin n))
    (absent : ∀ i, 615538/10^6 ≤ p.mean (Law.indicator ∘ bit A i)) : Nonempty (Scene p A) := by
  obtain ⟨H,M,L,full,mid,lo,high⟩ := three_groups (input p A) (univ : Finset (Fin n))
    (9/100) (38/100) (fun sub i => input_antitone p A sub i)
  exact ⟨⟨H,M,L,full,mid,lo,high,absent⟩⟩

namespace Scene
variable {p : Law Ω} {A : Ω → Finset (Fin n)} (D : Scene p A)

def highCtx (b : Fin 3) (h : HCtx n) : Coord (Fin n) := (before D.H (place h.1 b h.2) h.1,h.1)
def boundary (j : ℕ) (h : HCtx n) := othersBoundary D.H h.1 h.2 j
def stages (b : Stage) : Mass (Coord (Fin n)) :=
  if h : b.val<3 then (highMass D.H).map (D.highCtx ⟨b,h⟩) else visits D.H D.M
def lows := visits (finish D.H D.M) D.L

theorem high_stage (b : Fin 3) : D.stages b.castSucc = (highMass D.H).map (D.highCtx b) := by
  simp only [stages,Fin.val_castSucc,dif_pos b.isLt]
theorem mid_stage : D.stages 3=visits D.H D.M := by unfold stages; rw [dif_neg (by decide)]

def classMass (b : Stage) := (D.stages b).size
theorem high_mass (b : Fin 3) : D.classMass b.castSucc = (D.H.card:ℝ)/3 := by
  rw [classMass,high_stage]; exact high_size ..
theorem mid_mass : D.classMass 3=D.M.length := by rw [classMass,mid_stage,visits_size]

include D in
theorem coord_mean (c : Coord (Fin n)) : 615538/10^6 ≤ (state p A c.1).mean (rate p A c.1 c.2) := by
  change _ ≤ (p.map (obs A c.1)).mean (fun h => (p.given (obs A c.1) h).mean (Law.indicator ∘ bit A c.2))
  rw [Law.tower]; exact D.absentMean _

def nodeLaw (p : Law Ω) (A : Ω → Finset (Fin n)) (c : Coord (Fin n)) := nodes p A c.1 c.2
def W (b : Stage) : Mass (N × N) :=
  (D.stages b).bind (fun c => Mass.law ((nodeLaw p A c).product.law))

theorem W_eval (b : Stage) (f : N → N → ℝ) :
    D.W b (fun u => f u.1 u.2)=D.stages b (fun c => (nodeLaw p A c).iid f) := by
  unfold W; simp only [Mass.bind_apply,Mass.law_apply,Coupling.law_mean,Law.product_mean]
theorem W_size (b : Stage) : (D.W b).size=D.classMass b := by
  change D.W b (fun _ => 1: N × N → ℝ)=_
  rw [W_eval D b (fun _ _ => 1)]
  simp only [Law.iid,Law.mean_const]; rfl

/-- The three transports, in the order (1,1), (1,2), (2,2). -/
def boundaryIndex (s : Later) : ℕ := if s=2 then 2 else 1
def laterStage (s : Later) : Fin 3 := if s=0 then 1 else 2
theorem after_boundary (s : Later) : boundaryIndex s ≤ (laterStage s).val := by fin_cases s <;> decide

def fiberAt (s : Later) (h : HCtx n) (k : Finset (Fin n)) :=
  fiberNodes p A (D.highCtx (laterStage s) h).1 h.1 (D.boundary (boundaryIndex s) h) k

def labelsAt (s : Later) (h : HCtx n) := state p A (D.boundary (boundaryIndex s) h)
def binAt (s : Later) (h : HCtx n) := tag p A (D.boundary (boundaryIndex s) h) h.1

def gamma (s : Later) : Mass (Bin × N) :=
  (highMass D.H).bind (fun h => (Mass.law (D.labelsAt s h)).bind (fun k =>
    (Mass.law (D.fiberAt s h k)).map (fun n => (D.binAt s h k,n))))

def gammaInt (s : Later) (k : Bin) (f : N → ℝ) :=
  highMass D.H (fun h => packet p A (D.boundary (boundaryIndex s) h) (D.highCtx (laterStage s) h).1 h.1 k f)

theorem gamma_eval (s : Later) (k : Bin) (f : N → ℝ) :
    D.gamma s (fun u => if u.1=k then f u.2 else 0) = D.gammaInt s k f := by
  rw [gamma,Mass.bind_apply,gammaInt]
  apply congrArg (highMass D.H).integrate; funext h
  simp only [Mass.bind_apply,Mass.map_apply,Mass.law_apply,Function.comp_def,packet]
  apply congrArg (D.labelsAt s h).mean; funext v
  by_cases eq : D.binAt s h v=k
  · change (D.fiberAt s h v).mean (fun n => if D.binAt s h v=k then f n else 0)=
      if D.binAt s h v=k then (D.fiberAt s h v).mean f else 0
    simp [eq]
  · change (D.fiberAt s h v).mean (fun n => if D.binAt s h v=k then f n else 0)=
      if D.binAt s h v=k then (D.fiberAt s h v).mean f else 0
    simp [eq]

theorem gamma_size (s : Later) : (D.gamma s).size=(D.H.card:ℝ)/3 := by
  unfold gamma Mass.size
  simp only [Mass.bind_apply,Mass.map_apply,Mass.law_apply,Function.comp_def,Law.mean_const]
  exact high_size ..

def gain (b : Stage) := D.stages b (fun c => bestFinite (nodeLaw p A c))
def reward (s : Later) (k : Bin) := highMass D.H (fun h => (D.labelsAt s h).mean (fun key =>
  if D.binAt s h key=k then bestTail (D.fiberAt s h key) else 0))
def lowE := D.lows (fun c => input p A c.1 c.2)
def lowU := D.lows (fun c => independentGain p A c.1 c.2)
def lowV := D.lows (fun c => lowGain p A c.1 c.2 Low.L1)
def nodeL (b : Stage) := D.stages b (fun c => (nodeLaw p A c).mean lower)
def normalizer := (∑ b, D.nodeL b)+D.lowE

def raw : Certificate.Var → ℝ
  | .w b i j => (D.W b).atom (i,j)
  | .gamma s k i => (D.gamma s).atom (k,i)
  | .reward s k => D.reward s k
  | .g b => D.gain b
  | .low k => if k=0 then D.lowE else if k=1 then D.lowU else D.lowV

theorem W_raw (b : Stage) (f : N → N → ℝ) :
    Certificate.W D.raw b f = D.stages b (fun c => (nodeLaw p A c).iid f) := by
  rw [← W_eval]
  unfold Certificate.W
  have h := (D.W b).expand (fun u => f u.1 u.2)
  rw [Fintype.sum_prod_type] at h; exact h

theorem gamma_raw (s : Later) (k : Bin) (f : N → ℝ) :
    Certificate.Gm D.raw s k f = D.gammaInt s k f := by
  rw [← gamma_eval]
  have h := (D.gamma s).expand (fun u => if u.1=k then f u.2 else 0)
  rw [Fintype.sum_prod_type] at h
  simpa only [Certificate.Gm,raw,ite_mul,zero_mul,sum_ite_irrel,sum_const_zero,
    Finset.sum_ite_eq',mem_univ,ite_true] using h

end Scene
end
end Frankl.Reduction
#print axioms Frankl.Reduction.Scene.W_raw
#print axioms Frankl.Reduction.Scene.gamma_raw
