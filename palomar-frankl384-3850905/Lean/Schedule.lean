module

public import Walk
public import Priorities

@[expose] public section

namespace Frankl.Order
open Finset
noncomputable section
variable {α : Type*} [DecidableEq α]

theorem reads_disjoint {g : Finset α → α → Prop} {P : Finset α} {xs : List α}
    (h : Reads g P xs) : Disjoint P xs.toFinset ∧ xs.Nodup := by
  induction xs generalizing P with
  | nil => simp
  | cons i xs ih =>
    obtain ⟨dis,nodup⟩ := ih h.2.2
    have ni : i∉xs.toFinset := fun hi => disjoint_left.mp dis (mem_insert_self ..) hi
    refine ⟨?_,List.nodup_cons.mpr ⟨fun m => ni (List.mem_toFinset.mpr m),nodup⟩⟩
    apply disjoint_left.mpr
    intro a ha mem
    rcases List.mem_cons.mp (List.mem_toFinset.mp mem) with rfl | rest
    · exact h.1 ha
    · exact disjoint_left.mp dis (mem_insert_of_mem ha) (List.mem_toFinset.mpr rest)

theorem cost_sum {f : Finset α → α → ℝ} {g : α → ℝ} {P : Finset α} {xs : List α}
    (path : Reads (fun S i => f S i=g i) P xs) : cost f P xs=∑ i∈xs.toFinset, g i := by
  induction xs generalizing P with
  | nil => simp [cost]
  | cons i xs ih =>
    have ne := (List.nodup_cons.mp (reads_disjoint path).2).1
    rw [cost,path.2.1,ih path.2.2,List.toFinset_cons,sum_insert (by simpa using ne)]

theorem shift_reads {g : Finset α → α → Prop} {S P : Finset α} {xs : List α} (path : Reads g P xs)
    (dis : Disjoint S xs.toFinset) :
    Reads (fun U i => ∃ T, U=S∪T ∧ g T i) (S∪P) xs := by
  induction xs generalizing P with
  | nil => trivial
  | cons i xs ih =>
    have si : i∉S := fun m => disjoint_left.mp dis m (List.mem_toFinset.mpr (List.mem_cons_self ..))
    have dx : Disjoint S xs.toFinset := dis.mono_right (by simp)
    refine ⟨by simpa using And.intro si path.1,⟨P,rfl,path.2.1⟩,?_⟩
    simpa only [union_insert] using ih path.2.2 dx

variable {n : ℕ}
theorem high_suffix (H : Finset (Fin n)) (θ : Labels n) (j : ℕ) :
    ∃ ys : List (Fin n), ys.toFinset=H \ atBoundary H θ j ∧
      finish (atBoundary H θ j) ys=H ∧ Reads (fun P i => P=before H θ i) (atBoundary H θ j) ys := by
  classical
  let S := atBoundary H θ j
  let T := H \ S
  have sh : S ⊆ H := filter_subset .. 
  obtain ⟨ys,cover,read⟩ := read_priority T θ
  have yT : ys.toFinset=T := by simpa [finish] using cover
  have dis : Disjoint S ys.toFinset := yT ▸ disjoint_sdiff_self_right
  have shift := shift_reads (S:=S) read dis
  simp only [union_empty] at shift
  refine ⟨ys,yT,?_,reads_mono shift ?_⟩
  · change S∪ys.toFinset=H; rw [yT]; exact union_sdiff_of_subset sh
  · intro P i _ hi _ step
    obtain ⟨a,rfl,rfl⟩ := step
    have iT : i∈T := yT ▸ List.mem_toFinset.mpr hi
    have iH := (mem_sdiff.mp iT).1
    have late : j ≤ (θ i).val := by
      by_contra! early
      exact (mem_sdiff.mp iT).2 (mem_filter.mpr ⟨iH,early⟩)
    ext v
    change (v∈S ∪ before T θ i) ↔ _
    simp only [S,T,before,atBoundary,mem_union,mem_filter,mem_sdiff]
    constructor
    · rintro (⟨vH,lt⟩ | ⟨⟨vH,_⟩,earlier⟩)
      · exact ⟨vH,Or.inl (show θ v<θ i from lt.trans_le late)⟩
      · exact ⟨vH,earlier⟩
    · rintro ⟨vH,earlier⟩
      by_cases e : (θ v).val<j
      · exact Or.inl ⟨vH,e⟩
      · exact Or.inr ⟨⟨vH,fun h => e h.2⟩,earlier⟩

/-- Common integration over all other labels, with the target coordinate's stage weight. -/
def overHigh (H : Finset (Fin n)) (f : (i : Fin n) → Others i → ℝ) :=
  ∑ i∈H, (1/96)*(Law.uniform (Others i)).mean (f i)

theorem overHigh_congr {H : Finset (Fin n)} {f g : (i : Fin n) → Others i → ℝ}
    (eq : ∀ i∈H, ∀ θ, f i θ=g i θ) : overHigh H f=overHigh H g := by
  apply sum_congr rfl; intro i hi; rw [funext (eq i hi)]

theorem overHigh_mono {H : Finset (Fin n)} {f g : (i : Fin n) → Others i → ℝ}
    (le : ∀ i∈H, ∀ θ, f i θ≤g i θ) : overHigh H f≤overHigh H g :=
  sum_le_sum fun i hi => mul_le_mul_of_nonneg_left (Law.mean_mono _ (le i hi)) (by norm_num)

theorem overHigh_const (H : Finset (Fin n)) (c : ℝ) :
    overHigh H (fun _ _ => c)=(H.card:ℝ)/96*c := by simp [overHigh]; ring

theorem overHigh_add (H : Finset (Fin n)) (f g : (i : Fin n) → Others i → ℝ) :
    overHigh H (fun i θ => f i θ+g i θ)=overHigh H f+overHigh H g := by
  simp [overHigh,Law.mean_add,mul_add,sum_add_distrib]

theorem overHigh_smul (H : Finset (Fin n)) (c : ℝ) (f : (i : Fin n) → Others i → ℝ) :
    overHigh H (fun i θ => c*f i θ)=c*overHigh H f := by
  simp only [overHigh,Law.mean_smul,mul_sum]; apply sum_congr rfl; intro i _; ring

theorem high_average (H : Finset (Fin n)) (f : Labels n → Fin n → ℝ) :
    (Law.uniform (Labels n)).mean (fun θ => ∑ i∈H, f θ i) =
      ∑ b : Fin 96, overHigh H (fun i θ => f (place i b θ) i) := by
  classical
  have masked (i : Fin n) : (Law.uniform (Labels n)).mean (fun θ => f θ i)=
      ∑ b : Fin 96, (1/96)*(Law.uniform (Others i)).mean (fun θ => f (place i b θ) i) := by
    simp_rw [← split_average (f:=fun θ => f θ i)]
    rw [← Law.mean_sum]; simp
  simp only [overHigh]
  rw [sum_comm]
  unfold Law.mean
  simp only [mul_sum]
  rw [sum_comm]
  apply sum_congr rfl; intro i _
  simpa only [Law.mean,mul_sum] using masked i

end
end Frankl.Order
#print axioms Frankl.Order.high_suffix
#print axioms Frankl.Order.high_average
