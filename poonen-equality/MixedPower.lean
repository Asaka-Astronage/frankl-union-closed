import Preparing

namespace MixedPower
open Finset FranklCyclic

/-- A concrete exponent works for integral alphabets separated by one letter. -/
theorem strict_power_margin (q D : ℕ) (hq : 0 < q) :
    ∃ k : ℕ, D * q^k < (q+1)^k := by
  have growth (k : ℕ) : q^k * (q+k) ≤ q * (q+1)^k := by
    induction k with
    | zero => simp
    | succ k ih =>
      calc
        q^(k+1) * (q+(k+1)) ≤ q^k * (q+k) * (q+1) := by
          rw [pow_succ]
          nlinarith [Nat.zero_le (q^k*k)]
        _ ≤ q * (q+1)^k * (q+1) := Nat.mul_le_mul_right _ ih
        _ = _ := by ring
  let k := D*q
  refine ⟨k, ?_⟩
  have hpos : 0 < q^k := pow_pos hq _
  have first : q * (D*q^k) < q^k * (q+k) := by
    dsimp [k] at *
    nlinarith [Nat.mul_pos hq hpos]
  exact Nat.lt_of_mul_lt_mul_left (first.trans_le (growth k))

variable {α ι : Type*} [Fintype α] [DecidableEq α] [DecidableEq ι]

/-- A uniform pure layer has P letters. All mixed layers and all pairwise pure
overlaps have at most q<P letters. If the mean pure degree is strictly below
a rational threshold, a finite union-closed family crosses the same threshold. -/
theorem exists_below_of_mixed (I J : Finset ι) (S : ι → Finset (Finset α))
    (q a b : ℕ) (hq : 0 < q) (hi : I.Nonempty)
    (hs : ∀ i ∈ I, (S i).card = q+1)
    (hcap : ∀ i ∈ I, ∀ j ∈ I, i ≠ j → (S i ∩ S j).card ≤ q)
    (hsmall : ∀ j ∈ J, (S j).card ≤ q)
    (hjoin : ∀ i ∈ I ∪ J, ∀ j ∈ I ∪ J, ∃ l ∈ I ∪ J,
       ∀ A ∈ S i, ∀ B ∈ S j, A ∪ B ∈ S l)
    (hav : ∀ x, b * (∑ i ∈ I, freq (S i) x) < a * (I.card * (q+1))) :
    ∃ k : ℕ, ∃ F : Finset (Finset (Fin (k+1) × α)),
      Closed F ∧ (∃ A ∈ F, A.Nonempty) ∧ ∀ x, b * freq F x < a * F.card := by
  classical
  obtain ⟨k, margin⟩ := strict_power_margin q ((a*I.card^2+b*J.card)*q) hq
  let rows := fun i => repeatRows (S i) (k+1)
  let words := (I ∪ J).biUnion rows
  let F := words.image flattenRow
  refine ⟨k, F, flatten_closed _ ?_, ?_, ?_⟩
  · intro v hv w hw
    obtain ⟨i,hi',hv'⟩ := mem_biUnion.mp hv
    obtain ⟨j,hj',hw'⟩ := mem_biUnion.mp hw
    obtain ⟨l,hl,join⟩ := hjoin _ hi' _ hj'
    exact mem_biUnion.mpr ⟨l,hl,Fintype.mem_piFinset.mpr fun c =>
      join _ (Fintype.mem_piFinset.mp hv' c) _ (Fintype.mem_piFinset.mp hw' c)⟩
  · obtain ⟨i,hi'⟩ := hi
    have hcard : 1 < (S i).card := by rw [hs _ hi']; omega
    obtain ⟨A,hA,B,hB,hne⟩ := one_lt_card.mp hcard
    have exists_row : ∃ R ∈ S i, R.Nonempty := by
      by_cases h : A = ∅
      · exact ⟨B,hB,ne_empty_iff_nonempty.mp (by grind)⟩
      · exact ⟨A,hA,ne_empty_iff_nonempty.mp h⟩
    obtain ⟨R,hR,x,hx⟩ := exists_row
    let w : Fin (k+1) → Finset α := fun _ => R
    have hw : w ∈ words := mem_biUnion.mpr ⟨i,mem_union_left _ hi',
      Fintype.mem_piFinset.mpr fun _ => hR⟩
    exact ⟨_,mem_image.mpr ⟨w,hw,rfl⟩, (0,x), by simpa [flattenRow,w] using hx⟩
  · rintro ⟨j,x⟩
    have all := (product_layer_bounds I J S q (k+1) (fun _ => True) hcap hsmall).1
    simp only [filter_true, repeatRows_card] at all
    have model : (∑ i ∈ I, (S i).card^(k+1)) = I.card*(q+1)^(k+1) := by
      calc
        _ = ∑ _i ∈ I, (q+1)^(k+1) := sum_congr rfl (fun i h => by rw [hs i h])
        _ = _ := by simp
    have hF : F.card = words.card := card_image_of_injective _ flattenRow_injective
    rw [model, ← union_biUnion] at all
    have low : I.card*(q+1)^(k+1) ≤ F.card + I.card^2*q^(k+1) := by simpa [hF,words,rows] using all
    have event := (product_layer_bounds I J S q (k+1) (fun w => x ∈ w j) hcap hsmall).2
    have per (i : ι) (h : i ∈ I) :
        ((rows i).filter fun w => x ∈ w j).card = freq (S i) x * (q+1)^k := by
      simpa [rows, hs _ h, freq] using repeatRows_event (S i) k j (fun A => x ∈ A)
    have main : (∑ i ∈ I, ((rows i).filter fun w => x ∈ w j).card) =
        (∑ i ∈ I, freq (S i) x) * (q+1)^k := by
      rw [sum_mul]
      exact sum_congr rfl per
    have high : freq F (j,x) ≤ (∑ i ∈ I, freq (S i) x) * (q+1)^k + J.card*q^(k+1) := by
      rw [← main, show freq F (j,x) = _ from flatten_freq words j x]
      simpa [words,rows,union_biUnion,filter_union,filter_biUnion] using event
    have strict := Nat.mul_le_mul_right ((q+1)^k) (Nat.succ_le_of_lt (hav x))
    have up := Nat.mul_le_mul_left b high
    have down := Nat.mul_le_mul_left a low
    rw [pow_succ q, pow_succ (q+1)] at down
    rw [pow_succ q] at up
    nlinarith only [strict, up, down, margin]

#print axioms exists_below_of_mixed
end MixedPower
