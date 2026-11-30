module

public import Best
public import LowStrategy
public import Mass
public import Family

@[expose] public section

namespace Frankl.Reduction
open Finset GridRounding Frankl.Order History
noncomputable section
abbrev Stage := Fin 97
abbrev profileStage (b : Stage) : Fin 4 := ⟨b.val/32, by have := b.isLt; omega⟩

variable {n : ℕ} {Ω : Type*} [Fintype Ω]
structure Scene (p : Law Ω) (A : Ω → Finset (Fin n)) where
  H : Finset (Fin n)
  M : List (Fin n)
  L : List (Fin n)
  cover : finish (finish H M) L=univ
  middle : Reads (fun P i => 9/100 < input p A P i ∧ input p A P i ≤ 38/100) H M
  low : Reads (fun P i => input p A P i ≤ 9/100) (finish H M) L
  high : ∀ i∈H, ∀ P⊆H, i∉P → 38/100 < input p A P i
  absentMean : ∀ i, 61505352/10^8 ≤ p.mean (Law.indicator ∘ bit A i)

structure Source (p : Law Ω) (A : Ω → Finset (Fin n)) where
  F : Finset (Finset (Fin n))
  closed : Closed F
  hasMember : F.Nonempty
  inF : ∀ a, A a∈F
  uniformH : (state p A univ).entropy=Real.log F.card
  logpos : 0<Real.log F.card

theorem make_scene (p : Law Ω) (A : Ω → Finset (Fin n))
    (absent : ∀ i, 61505352/10^8 ≤ p.mean (Law.indicator ∘ bit A i)) : Nonempty (Scene p A) := by
  obtain ⟨H,M,L,full,mid,lo,high⟩ := three_groups (input p A) (univ : Finset (Fin n))
    (9/100) (38/100) (fun sub i => input_antitone p A sub i)
  exact ⟨⟨H,M,L,full,mid,lo,high,absent⟩⟩

namespace Scene
variable {p : Law Ω} {A : Ω → Finset (Fin n)} (D : Scene p A)

def highCtx (b : Fin 96) (h : HCtx n) : Coord (Fin n) := (before D.H (place h.1 b h.2) h.1,h.1)
def boundary (j : ℕ) (h : HCtx n) := othersBoundary D.H h.1 h.2 j
def stages (b : Stage) : Mass (Coord (Fin n)) :=
  if h : b.val<96 then (highMass D.H).map (D.highCtx ⟨b,h⟩) else visits D.H D.M
def lows := visits (finish D.H D.M) D.L

theorem high_stage (b : Fin 96) : D.stages b.castSucc = (highMass D.H).map (D.highCtx b) := by
  simp only [stages,Fin.val_castSucc,dif_pos b.isLt]
theorem mid_stage : D.stages 96=visits D.H D.M := by unfold stages; rw [dif_neg (by decide)]

def classMass (b : Stage) := (D.stages b).size
theorem high_mass (b : Fin 96) : D.classMass b.castSucc = (D.H.card:ℝ)/96 := by
  rw [classMass,high_stage]; exact high_size ..
theorem mid_mass : D.classMass 96=D.M.length := by rw [classMass,mid_stage,visits_size]

include D in
theorem coord_mean (c : Coord (Fin n)) : 61505352/10^8 ≤ (state p A c.1).mean (rate p A c.1 c.2) := by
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

def gain (b : Stage) := D.stages b (fun c => bestFinite (nodeLaw p A c))
def lowE := D.lows (fun c => input p A c.1 c.2)
def lowU := D.lows (fun c => independentGain p A c.1 c.2)
def lowV := D.lows (fun c => lowGain p A c.1 c.2 Low.L1)
def nodeL (b : Stage) := D.stages b (fun c => (nodeLaw p A c).mean lower)
def normalizer := (∑ b, D.nodeL b)+D.lowE


end Scene
end
end Frankl.Reduction
