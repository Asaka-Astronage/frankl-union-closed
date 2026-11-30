module

public import SceneSchedule
public import SceneFacts

@[expose] public section

namespace Frankl.Reduction
open Finset Frankl.Order History GridRounding Certificate.Data
noncomputable section
variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)}

theorem mean_cost {Y Z : Type*} [Fintype Y] [DecidableEq Z] (q : Law Y)
    (f : Y → Finset Z → Z → ℝ) (P : Finset Z) (xs : List Z) :
    q.mean (fun k => cost (f k) P xs) = cost (fun S i => q.mean (fun k => f k S i)) P xs := by
  induction xs generalizing P with
  | nil => simp [cost]
  | cons i xs ih => rw [cost]; simp only [cost,Law.mean_add,ih]

theorem reads_start {Z : Type*} [DecidableEq Z] {P S : Finset Z} {xs : List Z}
    {r : Finset Z → Z → Prop} (h : Reads r P xs) (sub : S⊆P) :
    Reads (fun T i => S⊆T ∧ r T i) P xs := by
  induction xs generalizing P with
  | nil => trivial
  | cons i xs ih => exact ⟨h.1,⟨sub,h.2.1⟩,ih h.2.2 (sub.trans (subset_insert ..))⟩

namespace Scene
variable (D : Scene p A)

def suffixSum (θ : Labels n) (j : ℕ) (f : Fin n → ℝ) :=
  ∑ i∈D.H, if j≤(θ i).val then f i else 0

theorem suffix_eq (θ : Labels n) (j : ℕ) (f : Fin n → ℝ) :
    ∑ i∈D.H \ atBoundary D.H θ j, f i = D.suffixSum θ j f := by
  have eq : D.H \ atBoundary D.H θ j=D.H.filter (fun i => j≤(θ i).val) := by
    ext i; by_cases hi : i∈D.H <;> simp [atBoundary,hi]
  rw [eq,sum_filter]; rfl

theorem suffix_average (j : ℕ) (f : Labels n → Fin n → ℝ) :
    (Law.uniform (Labels n)).mean (fun θ => D.suffixSum θ j (f θ))=
      ∑ b : Fin 3, if j≤b.val then highMass D.H (fun h => f (place h.1 b h.2) h.1) else 0 := by
  simp only [suffixSum]; rw [high_average]; apply sum_congr rfl; intro b _
  simp only [place_self]; by_cases h : j≤b.val
  · simp only [if_pos h]; rfl
  · simp only [if_neg h]
    change (highMass D.H) (fun _ => 0)=0
    exact Mass.zero _

def tailCost (S P : Finset (Fin n)) (i : Fin n) :=
  (state p A S).mean fun k => bestTail (fiberNodes p A P i S k)

theorem tail_fixed (src : Source p A) (j : ℕ) (θ : Labels n) :
    D.suffixSum θ j (fun i => tailCost (p:=p) (A:=A) (atBoundary D.H θ j) (before D.H θ i) i)
      +D.gain 3+D.lowV ≤
    D.suffixSum θ j (fun i => input p A (before D.H θ i) i) +
      D.stages 3 (inputCost p A)+D.lowE := by
  let S := atBoundary D.H θ j
  obtain ⟨ys,cover,endp,path⟩ := high_suffix D.H θ j
  let early (k : Finset (Fin n)) (P : Finset (Fin n)) (i : Fin n) :=
    if i∈D.H then bestTail (fiberNodes p A P i S k) else bestFinite (fiberNodes p A P i S k)
  have earlySteps (k : Finset (Fin n)) :
      Reads (fun P i => Advances (fiberLaw p A S k) A 1 P i (early k P i)) S (ys++D.M) := by
    rw [reads_append,endp]; constructor
    · apply reads_mono (reads_start path (Subset.rfl))
      intro P i _ hi fresh mem
      have inH := (mem_sdiff.mp (cover ▸ List.mem_toFinset.mpr hi)).1
      simp only [early,if_pos inH]
      rw [← actual_fiber_nodes p A P i (S:=S) mem.1 k]
      exact tail_best_step _ _ _ _ fresh
    · apply reads_mono (reads_start D.middle (filter_subset (fun v => (θ v).val<j) D.H))
      intro P i _ hi fresh mem
      have out : i∉D.H := fun h => disjoint_left.mp (reads_disjoint D.middle).1 h (List.mem_toFinset.mpr hi)
      simp only [early,if_neg out]
      rw [← actual_fiber_nodes p A P i (S:=S) mem.1 k]
      exact finite_best_step _ _ _ _ fresh
  have endm : finish S (ys++D.M)=finish D.H D.M := by rw [finish_append,endp]
  let late (P : Finset (Fin n)) (i : Fin n) := lowGain p A P i Low.L1
  have lowSteps : Reads (fun P i => Advances p A 1 P i (late P i)) (finish S (ys++D.M)) D.L := by
    rw [endm]; exact reads_mono D.low (fun P i _ _ fresh e => D.low_one P i fresh e)
  have h := shared_budget p A src.F src.hasMember src.closed src.inF src.uniformH S (ys++D.M) D.L
    (endm.symm ▸ D.cover) early late earlySteps lowSteps
  have endh : finish S ys=D.H := endp
  simp only [cost_append,endh,endm,Law.mean_add,mean_cost] at h
  have eh : cost (fun P i => (state p A S).mean (fun k => early k P i)) S ys =
      D.suffixSum θ j (fun i => tailCost (p:=p) (A:=A) S (before D.H θ i) i) := by
    rw [← D.suffix_eq,← cover]
    apply cost_sum; apply reads_mono path
    rintro P i _ hi _ rfl
    have inH := (mem_sdiff.mp (cover ▸ List.mem_toFinset.mpr hi)).1
    simp only [early,if_pos inH,tailCost]
  have ei : cost (input p A) S ys=D.suffixSum θ j (fun i => input p A (before D.H θ i) i) := by
    rw [← D.suffix_eq,← cover]
    apply cost_sum; exact reads_mono path (fun _ _ _ _ _ eq => eq ▸ rfl)
  have em : D.gain 3 ≤ cost (fun P i => (state p A S).mean (fun k => early k P i)) D.H D.M := by
    rw [gain,D.mid_stage]
    change cost (fun P i => bestFinite (nodes p A P i)) D.H D.M ≤ _
    apply cost_mono; apply reads_mono D.middle
    intro P i _ hi _ _
    have out : i∉D.H := fun m => disjoint_left.mp (reads_disjoint D.middle).1 m (List.mem_toFinset.mpr hi)
    change bestFinite (nodes p A P i) ≤ _
    simp only [early,if_neg out]
    rw [← node_mixture p A P i S]; exact best_convex .. 
  rw [eh,ei] at h
  rw [D.mid_stage]
  change _+D.gain 3+D.lowV ≤ _+cost (input p A) D.H D.M+D.lowE
  change _+_+D.lowV ≤ _+_+D.lowE at h
  linarith only [h,em]

def tailStage (j : ℕ) (b : Fin 3) :=
  highMass D.H (fun h => tailCost (p:=p) (A:=A) (D.boundary j h) (D.highCtx b h).1 h.1)

theorem reward_stage (s : Later) : D.tailStage (boundaryIndex s) (laterStage s)= ∑ k,D.reward s k :=
  (D.reward_sum s).symm

def inputStage (b : Stage) := D.stages b (inputCost p A)

theorem tail_averaged (src : Source p A) (j : ℕ) :
    (∑ b : Fin 3, if j≤b.val then D.tailStage j b else 0)+D.gain 3+D.lowV ≤
    (∑ b : Fin 3, if j≤b.val then D.inputStage b.castSucc else 0)+D.inputStage 3+D.lowE := by
  have h := (Law.uniform (Labels n)).mean_mono (D.tail_fixed src j)
  simp only [Law.mean_add,Law.mean_const,D.suffix_average] at h
  have e : (fun b : Fin 3 => if j≤b.val then highMass D.H (fun h =>
        tailCost (p:=p) (A:=A) (atBoundary D.H (place h.1 b h.2) j) (before D.H (place h.1 b h.2) h.1) h.1) else 0)=
        (fun b : Fin 3 => if j≤b.val then D.tailStage j b else 0) := by
    funext b; by_cases ok : j≤b.val
    · simp only [if_pos ok,boundary_same _ _ _ _ ok]; rfl
    · simp [ok]
  have e' (b : Fin 3) : D.inputStage b.castSucc =
      highMass D.H (fun h => input p A (before D.H (place h.1 b h.2) h.1) h.1) := by
    rw [inputStage,D.high_stage]; rfl
  rw [e] at h
  simp only [e']; exact h

end Scene
end
end Frankl.Reduction
#print axioms Frankl.Reduction.Scene.tail_averaged
