module

public import Clock0905.PhysicalMenu
public import Schedule

@[expose] public section

namespace Clock0905Private.PrefixTail
end Clock0905Private.PrefixTail
open Clock0905Private.PrefixTail

namespace Frankl.Clock0905
open Finset History Real Order
noncomputable section
variable {α β : Type} [Fintype α] [DecidableEq α] [LinearOrder β]

theorem suffix_reads (H S : Finset α) (key : α → β) (inj : Function.Injective key)
    (sub : S ⊆ H) (down : ∀ i∈S, earlier H key i ⊆ S) :
    ∃ ys : List α, ys.toFinset = H \ S ∧ finish S ys=H ∧
      Reads (fun T i => T = earlier H key i) S ys := by
  obtain ⟨ys,cover,path⟩ := sorted_reads (H \ S) key inj
  have same : ys.toFinset = H \ S := by simpa [finish] using cover
  have shift := shift_reads (S:=S) path (same ▸ disjoint_sdiff_self_right)
  rw [union_empty] at shift
  refine ⟨ys,same,?_,reads_mono shift ?_⟩
  · unfold finish; rw [same,union_sdiff_of_subset sub]
  · intro T i _ hi _ step
    obtain ⟨T,rfl,rfl⟩ := step
    have mem := mem_sdiff.mp (same ▸ List.mem_toFinset.mpr hi)
    ext j
    simp only [earlier,mem_union,mem_filter,mem_sdiff]
    constructor
    · rintro (hj|⟨⟨jH,_⟩,lt⟩)
      · refine ⟨sub hj,?_⟩
        by_contra! le
        rcases le.eq_or_lt with eq|lt
        · exact mem.2 (inj eq ▸ hj)
        · exact mem.2 (down j hj (mem_filter.mpr ⟨mem.1,lt⟩))
      · exact ⟨jH,lt⟩
    · rintro ⟨jH,lt⟩
      by_cases jS : j∈S
      · exact Or.inl jS
      · exact Or.inr ⟨⟨jH,jS⟩,lt⟩

theorem _root_.Clock0905Private.PrefixTail.prefix_subset {S T : Finset α} {xs : List α} {g : Finset α → α → Prop}
    (path : Reads g T xs) (st : S ⊆ T) : Reads (fun U i => S ⊆ U ∧ g U i) T xs := by
  induction xs generalizing T with
  | nil => trivial
  | cons i xs ih => exact ⟨path.1,⟨st,path.2.1⟩,ih path.2.2 (st.trans (subset_insert ..))⟩

theorem _root_.Clock0905Private.PrefixTail.mean_cost {Y : Type} [Fintype Y] (μ : Law Y)
    (f : Y → Finset α → α → ℝ) (P : Finset α) (xs : List α) :
    μ.mean (fun k => cost (f k) P xs) = cost (fun T i => μ.mean (fun k => f k T i)) P xs := by
  induction xs generalizing P with
  | nil => simp [cost]
  | cons i xs ih => rw [cost]; simp only [cost,Law.mean_add,ih]

structure MiddleValue (v : GridValue) : Prop where
  step : ∀ {Ω α : Type} [Fintype Ω] [Fintype α] [DecidableEq α]
    (p : Law Ω) (A : Ω → Finset α) (T : Finset α) (i : α), i ∉ T →
    Advances p A 1 T i (v (readLaw p A T i))
  convex : ∀ {Y : Type} [Fintype Y] (μ : Law Y) (f : Y → Law (Fin 233)),
    v (μ.mix f) ≤ μ.mean (v ∘ f)

theorem menu_middle (menu : List PaidTable) : MiddleValue (menuValue menu) := by
  constructor
  · intro Ω α _ _ _ p A T i fresh
    induction menu with
    | nil => exact zero_step p A T i fresh
    | cons a as ih => exact advances_max p A (a.paid p A T i fresh) ih
  · intro Y _ μ f
    induction menu with
    | nil => exact (μ.mean_const 0).ge
    | cons a as ih =>
      apply max_le
      · rw [Law.mix_mean]
        exact μ.mean_mono fun k => le_max_left ..
      · exact ih.trans (μ.mean_mono fun k => le_max_right ..)

variable (F : Finset (Finset α)) [Nonempty ↥F]

def midPay (mid : GridValue) (T : Finset α) (i : α) :=
  mid (readLaw (FamilyLaw.p F) (FamilyLaw.member F) T i)

def suffixSurplus (H S : Finset α) (key : α → β) (menu : List PaidTable) :=
  ∑ i∈H, if i∈S then 0 else
    let T := earlier H key i
    sharedValue (FamilyLaw.p F) (FamilyLaw.member F) (menuValue menu) S T i -
      input (FamilyLaw.p F) (FamilyLaw.member F) T i

theorem fixed_tail_budget (closed : Closed F) (H S : Finset α) (key : α → β) (inj : Function.Injective key)
    (sub : S ⊆ H) (down : ∀ i∈S, earlier H key i ⊆ S)
    (menu : List PaidTable) (mid : GridValue) (hm : MiddleValue mid) (low : Finset α → α → ℝ)
    (M L : List α) (middle : Reads (fun _ _ => True) H M)
    (late : Reads (fun T i => Advances (FamilyLaw.p F) (FamilyLaw.member F) 1 T i (low T i)) (finish H M) L)
    (full : finish (finish H M) L = univ) :
    suffixSurplus F H S key menu + cost (midPay F mid) H M + cost low (finish H M) L ≤
      cost (input (FamilyLaw.p F) (FamilyLaw.member F)) H M +
      cost (input (FamilyLaw.p F) (FamilyLaw.member F)) (finish H M) L := by
  let p := FamilyLaw.p F
  let A := FamilyLaw.member F
  obtain ⟨ys,cover,endp,path⟩ := suffix_reads H S key inj sub down
  let early (k T : Finset α) (i : α) := (if i∈H then menuValue menu else mid) (sharedLaw p A S T i k)
  have steps (k : Finset α) : Reads (fun T i => Advances (fiberLaw p A S k) A 1 T i (early k T i)) S (ys++M) := by
    rw [reads_append,endp]; constructor
    · apply reads_mono (prefix_subset path Subset.rfl)
      intro T i _ hi fresh h
      have ih := (mem_sdiff.mp (cover ▸ List.mem_toFinset.mpr hi)).1
      simp only [early,if_pos ih]
      exact menu_step p A h.1 i fresh k menu
    · apply reads_mono (prefix_subset middle sub)
      intro T i _ hi fresh h
      have ih : i ∉ H := fun x => disjoint_left.mp (reads_disjoint middle).1 x (List.mem_toFinset.mpr hi)
      simp only [early,if_neg ih,← sharedLaw_actual p A h.1]
      exact hm.step _ _ _ _ fresh
  have endm : finish S (ys++M)=finish H M := by rw [finish_append,endp]
  obtain ⟨w⟩ := (inferInstance : Nonempty ↥F)
  have h := shared_budget p A F ⟨w.val,w.property⟩ closed
    (fun w => w.property) (FamilyLaw.full_entropy F) S (ys++M) L (endm ▸ full) early low steps (endm ▸ late)
  simp only [cost_append,endp,endm,Law.mean_add,mean_cost] at h
  let T := earlier H key
  let gain := fun i => sharedValue p A (menuValue menu) S (T i) i
  have e1 : cost (fun P i => (state p A S).mean (fun k => early k P i)) S ys = ∑ i∈H \ S, gain i := by
    rw [← cover]; apply cost_sum; apply reads_mono path
    rintro P i _ hi _ rfl
    have ih := (mem_sdiff.mp (cover ▸ List.mem_toFinset.mpr hi)).1
    simp only [early,if_pos ih]; rfl
  have e2 : cost (input p A) S ys = ∑ i∈H \ S, input p A (T i) i := by
    rw [← cover]; apply cost_sum; exact reads_mono path fun _ _ _ _ _ eq => eq ▸ rfl
  have m : cost (midPay F mid) H M ≤ cost (fun P i => (state p A S).mean (fun k => early k P i)) H M := by
    apply cost_mono; apply reads_mono middle
    intro P i _ hi _ _
    have ih : i ∉ H := fun x => disjoint_left.mp (reads_disjoint middle).1 x (List.mem_toFinset.mpr hi)
    simp only [early,if_neg ih,midPay]
    rw [← sharedLaw_mix p A S P i]; exact hm.convex .. 
  have es : suffixSurplus F H S key menu = (∑ i∈H \ S, gain i) - ∑ i∈H \ S, input p A (T i) i := by
    rw [← sum_sub_distrib,← filter_notMem_eq_sdiff,sum_filter]
    unfold suffixSurplus; apply sum_congr rfl; intro i _; by_cases hi : i∈S <;> simp [hi,gain,T,p,A]
  rw [e1,e2] at h; rw [es]; linarith only [h,m]

end
end Frankl.Clock0905
