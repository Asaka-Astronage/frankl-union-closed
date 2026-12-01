module

public import Clock0905.AverageCharge

@[expose] public section

namespace Clock0905Private.SharedCut
end Clock0905Private.SharedCut
open Clock0905Private.SharedCut

namespace Frankl.Clock0905
open Finset History Real
noncomputable section
variable {α Ω β : Type*} [Fintype α] [LinearOrder α] [Fintype Ω] [LinearOrder β]

def earlier (H : Finset α) (key : α → β) (i : α) := H.filter fun v => key v < key i

theorem _root_.Clock0905Private.SharedCut.ordered_inputs (p : Law Ω) (A : Ω → Finset α) (key : α → β)
    (inj : Function.Injective key) (H : Finset α) :
    (state p A H).entropy = (state p A ∅).entropy + ∑ i ∈ H, input p A (earlier H key i) i := by
  induction H using Finset.strongInductionOn
  rename_i H ih
  rcases H.eq_empty_or_nonempty with rfl|ne
  · simp
  obtain ⟨i,hi,last⟩ := H.exists_max_image key ne
  let T := H.erase i
  have step := input_step p A T i (notMem_erase i H)
  have ins : insert i T = H := insert_erase hi
  rw [ins,ih T (erase_ssubset hi)] at step
  have same (v : α) (hv : v ∈ T) : earlier H key v = earlier T key v := by
    ext w
    have h (hw : key w < key v) : w ≠ i := by
      rintro rfl; exact (not_lt_of_ge (last v (mem_of_mem_erase hv))) hw
    simp only [earlier,T,mem_filter,mem_erase]
    tauto
  have endEq : earlier H key i = T := by
    ext w; simp only [T,earlier,mem_erase,mem_filter]
    constructor
    · exact fun h => ⟨fun e => h.2.ne (congrArg key e),h.1⟩
    · exact fun h => ⟨h.2,lt_of_le_of_ne (last w h.2) (fun e => h.1 (inj e))⟩
  have sumEq := sum_erase_add H (fun v => input p A (earlier H key v) v) hi
  rw [← sumEq,endEq]
  change _ = _ + ((∑ v ∈ T, input p A (earlier H key v) v)+_)
  simp_rw [sum_congr rfl (fun v hv => congrArg (fun P => input p A P v) (same v hv))]
  linarith only [step]

variable (F : Finset (Finset α)) [Nonempty ↥F]

/-- On a prefix cut, charge and unread input can be expressed on the *same*
fixed order of all high coordinates. The other coordinates need only their
total residual entropy after the high group is read. -/
theorem prefix_budget (closed : Closed F) (H R : Finset α) (sub : R ⊆ H)
    (key : α → β) (inj : Function.Injective key)
    (down : ∀ i ∈ R, earlier H key i ⊆ R)
    (B : α → ℝ) (hB : ∀ i, B i ∈ Set.Ico (0:ℝ) 1) :
    ∑ i ∈ H, (if i ∈ R then capGain F (earlier H key i) i (B i) -
      endpointMass F (R.erase i) i * log (1+B i)
      else -input (FamilyLaw.p F) (FamilyLaw.member F) (earlier H key i) i) ≤
      log F.card - (state (FamilyLaw.p F) (FamilyLaw.member F) H).entropy := by
  let u := FamilyLaw.p F
  let A := FamilyLaw.member F
  have same (i : α) (hi : i ∈ R) : earlier R key i = earlier H key i := by
    ext v
    simp only [earlier,mem_filter]
    exact ⟨fun h => ⟨sub h.1,h.2⟩, fun h => ⟨down i hi (mem_filter.mpr h),h.2⟩⟩
  have hc := priority_charge F key inj closed R B hB
  change (∑ i ∈ R, (capGain F (earlier R key i) i (B i) - _)) ≤ _ at hc
  have hH := ordered_inputs u A key inj H
  have hR := ordered_inputs u A key inj R
  rw [← sum_sdiff sub] at hH ⊢
  have hsum : ∀ (f g : α → ℝ), (∑ i ∈ H \ R, if i ∈ R then f i else g i) = ∑ i ∈ H \ R, g i :=
    fun f g => sum_congr rfl fun i hi => ite_eq_right (mem_sdiff.mp hi).2
  rw [hsum, sum_neg_distrib, sum_congr rfl (fun i hi => ite_eq_left hi)]
  simp_rw [sum_congr rfl (fun i hi => congrArg (fun P => input u A P i) (same i hi))] at hR
  simp_rw [sum_congr rfl (fun i hi => congrArg
    (fun P => capGain F P i (B i)-endpointMass F (R.erase i) i*log (1+B i)) (same i hi))] at hc
  change _ ≤ log F.card - (state u A H).entropy
  linarith only [hc,hH,hR]

variable {n S : ℕ}
abbrev Coords (n : ℕ) := Fin (n+1)
abbrev Ranks (n : ℕ) := Equiv.Perm (Coords n)
def priorityKey (θ : Coords n → Fin S) (σ : Ranks n) (i : Coords n) := toLex (θ i,σ i)

def cutSet (H : Finset (Coords n)) (θ : Coords n → Fin S) (σ : Ranks n)
    (j : Fin S) (k : Fin (n+2)) :=
  H.filter fun i => θ i < j ∨ θ i = j ∧ (σ i).val < k.val

theorem cut_down (H : Finset (Coords n)) (θ : Coords n → Fin S) (σ : Ranks n)
    (j : Fin S) (k : Fin (n+2)) :
    ∀ i ∈ cutSet H θ σ j k, earlier H (priorityKey θ σ) i ⊆ cutSet H θ σ j k := by
  intro i hi v hv
  obtain ⟨_,hj⟩ := mem_filter.mp hi
  obtain ⟨vH,hv⟩ := mem_filter.mp hv
  apply mem_filter.mpr; refine ⟨vH,?_⟩
  rcases Prod.Lex.toLex_lt_toLex.mp hv with lt|⟨eq,lt⟩
  · exact Or.inl (lt.trans_le (hj.elim (·.le) (fun h => h.1.le)))
  · change θ v = θ i at eq
    rw [eq]; rcases hj with h|⟨h,lt'⟩
    · exact Or.inl h
    · exact Or.inr ⟨h,lt_trans (show (σ v).val < (σ i).val from lt) lt'⟩

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.prefix_budget
