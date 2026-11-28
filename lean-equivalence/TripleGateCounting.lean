import TripleGateRows

namespace FranklCyclic
open Finset
variable {I V : Type*} [Fintype I] [DecidableEq I] [DecidableEq V]

private theorem prod_one_different (T : Finset I) (j : I) (hj : j ∈ T) (a b : ℕ) :
    (∏ i ∈ T, (if i=j then a else b)) = a*b^(T.card-1) := by
  rw [← mul_prod_erase T _ hj]
  simp only [ite_true]
  congr 1
  calc
    _ = ∏ _i ∈ T.erase j, b := prod_congr rfl (fun i hi => by simp [(mem_erase.mp hi).1])
    _ = _ := by simp [card_erase_of_mem hj]

private theorem sum_one_different (T : Finset I) (j : I) (hj : j ∈ T) (a b : ℕ) :
    (∑ i ∈ T, (if i=j then a else b)) = a+(T.card-1)*b := by
  rw [← add_sum_erase T _ hj]
  simp only [ite_true]
  congr 1
  calc
    _ = ∑ _i ∈ T.erase j, b := sum_congr rfl (fun i hi => by simp [(mem_erase.mp hi).1])
    _ = _ := by simp [card_erase_of_mem hj]

theorem uniformGate_counts (U : Finset V) (t : V) (ht : t ∈ U) :
    let K := Fintype.card I
    let h := U.card-1
    (gatePos (fun _ : I => U) t).card+h^K=U.card^K ∧
    ∀ i : I, (gateSingle (fun _ : I => U) t i).card=h^(K-1) := by
  dsimp only
  constructor
  · simpa [card_erase_of_mem ht] using gatePos_card (I := I) (fun _ => U) t
  · intro i
    rw [gateSingle_card]
    simp [card_erase_of_mem ht]

theorem markedGate_counts (U : Finset V) (t : V) (ht : t ∈ U) (P : V → Prop) [DecidablePred P]
    (hp : P t) (j : I) :
    let K := Fintype.card I
    let h := U.card-1
    let f := (U.filter P).card
    let A := Function.update (fun _ : I => U) j (U.filter P)
    (gatePos A t).card+(f-1)*h^(K-1)=f*U.card^(K-1) ∧
    (∑ i, (gateSingle A t i).card) = h^(K-1)+(K-1)*((f-1)*h^(K-2)) := by
  let K := Fintype.card I
  let h := U.card-1
  let f := (U.filter P).card
  let A := Function.update (fun _ : I => U) j (U.filter P)
  have ht' : t ∈ U.filter P := mem_filter.mpr ⟨ht,hp⟩
  have hA (i : I) : (A i).card = (if i=j then f else U.card) := by
    by_cases he : i=j <;> simp [A,f,he]
  have hAE (i : I) : ((A i).erase t).card = (if i=j then f-1 else h) := by
    by_cases he : i=j <;> simp [A,h,f,he,card_erase_of_mem ht,card_erase_of_mem ht']
  have hp0 := gatePos_card A t
  simp_rw [hA,hAE] at hp0
  rw [prod_one_different _ j (mem_univ _),prod_one_different _ j (mem_univ _)] at hp0
  refine ⟨by simpa using hp0,?_⟩
  have he (i : I) : (gateSingle A t i).card =
      (if i=j then h^(K-1) else (f-1)*h^(K-2)) := by
    rw [gateSingle_card]
    simp_rw [hAE]
    by_cases hij : i=j
    · subst i
      simp only [eq_self_iff_true,ite_true]
      calc
        _ = ∏ _w ∈ univ.erase j, h := prod_congr rfl (fun w hw => by simp [(mem_erase.mp hw).1])
        _ = _ := by simp [K]
    · have hj : j ∈ univ.erase i := by simp [Ne.symm hij]
      rw [prod_one_different _ j hj]
      simp [hij,K,Nat.sub_sub]
  change (∑ i, (gateSingle A t i).card) = h^(K-1)+(K-1)*((f-1)*h^(K-2))
  simp_rw [he]
  simpa using sum_one_different (univ : Finset I) j (mem_univ _) (h^(K-1)) ((f-1)*h^(K-2))

private theorem size5Gate (A : I → Finset V) (t : V) (ht : ∀ i, t ∈ A i)
    (H : I → Finset (Finset (Fin 3))) (hH : ∀ i, (H i).card=5) :
    (rawGate A t H univ).card + 3*(∑ i, (gateSingle A t i).card)=8*(gatePos A t).card := by
  have h := rawGate_card A t ht H (univ : Finset (Finset (Fin 3)))
  have hg := (innerCube_counts 0).1
  simp_rw [hH] at h
  rw [← mul_sum, hg] at h
  have h' := gateMany_card A t ht
  omega

variable {X : Type*} [Fintype X] [DecidableEq X] [Nonempty X]

/-- All inner and outer degrees, and both counts before subtracting the
single-activation corrections. No symmetry of the underlying letters is assumed. -/
theorem tripleGate_counts (F : Finset (Finset X)) (ht : univ ∈ F) (f l r : ℕ)
    (hf : ∀ x, freq F x = f) (hKpos : 0<3*l+r) :
    let I := TripleIndex l r
    let K := 3*l+r
    let h := F.card-1
    let H := @tripleTrace l r
    let G := tripleGateFamily F H
    ∃ (P Px s e : ℕ), P+h^K=F.card^K ∧ Px+(f-1)*h^(K-1)=f*F.card^(K-1) ∧
      G.card+3*K*h^(K-1)=1+8*P ∧
      s+(K+2*l)*h^(K-1)=1+4*P ∧
      e+3*(h^(K-1)+(K-1)*((f-1)*h^(K-2)))=8*Px ∧
      (∀ i, insideFreq G i=s) ∧ (∀ y, outsideFreq G y=e) := by
  classical
  let I := TripleIndex l r
  let K := 3*l+r
  let h := F.card-1
  let H := @tripleTrace l r
  let A := fun _ : I => F
  let G := tripleGateFamily F H
  let R := rawGate A univ H univ
  let P := (gatePos A univ).card
  let N := (gateMany A univ).card
  let L := F.card
  have hK : Fintype.card I=K := tripleIndex_card l r
  have h0 := root_not_gate F ht H
  obtain ⟨hP,hs⟩ := uniformGate_counts (I := I) F univ ht
  rw [hK] at hP
  have hsing (i : I) : (gateSingle A univ i).card=h^(K-1) := by simpa [hK] using hs i
  have hsum : (∑ i, (gateSingle A univ i).card) = K*h^(K-1) := by simp [hsing,hK]
  have hn : N+K*h^(K-1)=P := by simpa [hsum] using gateMany_card A univ (fun _ => ht)
  have rawCard := size5Gate A univ (fun _ => ht) H (fun i => (tripleTrace_valid i).2.2)
  rw [hsum] at rawCard
  have gc : G.card=1+R.card := by
    rw [show G=insert (univ,∅) (R.image flattenGate) from rfl,card_insert_of_notMem h0,
      card_image_of_injective _ flattenGate_injective]
    change R.card+1=1+R.card
    omega
  have ic (x : Fin 3) : insideFreq G x = 1+(7*l+3*r)*h^(K-1) + 4*N := by
    have hpf : (univ,∅) ∉ (R.image flattenGate).filter (fun p => x ∈ p.1) :=
      fun hm => h0 (mem_filter.mp hm).1
    have hinner := rawGate_card A univ (fun _ => ht) (fun i => (H i).filter (fun B => x ∈ B))
      ((univ : Finset (Finset (Fin 3))).filter (fun B => x ∈ B))
    simp_rw [hsing] at hinner
    rw [← sum_mul,show (∑ i, ((H i).filter (fun B => x ∈ B)).card)=7*l+3*r
      from tripleTrace_mass l r x, show ((univ : Finset (Finset (Fin 3))).filter
      (fun B => x ∈ B)).card=4 from (innerCube_counts x).2] at hinner
    change ((insert (univ,∅) (R.image flattenGate)).filter (fun p => x ∈ p.1)).card=_
    rw [filter_insert]
    simp only [mem_univ,ite_true]
    rw [card_insert_of_notMem hpf,filter_image,card_image_of_injective _ flattenGate_injective]
    change ((rawGate A univ H univ).filter (fun p => x ∈ p.1)).card+1=_
    rw [rawGate_inner_filter A univ H univ (fun B => x ∈ B),hinner]
    dsimp [N]
    omega
  let θ := h^(K-1)+(K-1)*((f-1)*h^(K-2))
  let α := f*L^(K-1)
  let β := (f-1)*h^(K-1)
  let Px := α-β
  have oc (y : I × X) : outsideFreq G y +3*θ=8*Px ∧ Px+β=α := by
    obtain ⟨j,x⟩ := y
    let Q := fun B : Finset X => x ∈ B
    let A' := Function.update A j (F.filter Q)
    have htt (k : I) : univ ∈ A' k := by by_cases hkj : k=j <;> simp [A',A,Q,hkj,ht]
    have hg := size5Gate A' univ htt H (fun i => (tripleTrace_valid i).2.2)
    obtain ⟨hpos,htheta⟩ := markedGate_counts F univ ht Q (mem_univ x) j
    have hcf : (F.filter Q).card=f := hf x
    rw [hcf,hK] at hpos htheta
    change (gatePos A' univ).card+β=α at hpos
    change (∑ i, (gateSingle A' univ i).card)=θ at htheta
    rw [htheta, show (gatePos A' univ).card=Px by dsimp [Px]; omega] at hg
    change ((insert (univ,∅) (R.image flattenGate)).filter (fun p => (j,x) ∈ p.2)).card+3*θ=8*Px ∧ _
    rw [filter_insert]
    simp only [notMem_empty,ite_false]
    rw [filter_image,card_image_of_injective _ flattenGate_injective]
    have he : (R.filter (fun p => (j,x) ∈ (flattenGate p).2)) =
        (rawGate A' univ H univ) := by
      simpa [R,flattenGate,flattenRow,Q,A',A] using rawGate_outer_filter A univ
        (fun _ => ht) H (univ : Finset (Finset (Fin 3))) Q (mem_univ x) j
    rw [he]
    exact ⟨hg,by dsimp [Px]; omega⟩
  by_cases hI : Nonempty I
  · let _ : Nonempty I := hI
    let y : I × X := Classical.choice inferInstance
    refine ⟨P,Px,insideFreq G 0,outsideFreq G y,hP,(oc y).2,?_,?_,(oc y).1,?_,?_⟩
    · change G.card+3*K*h^(K-1)=1+8*P
      change R.card+3*(K*h^(K-1))=8*P at rawCard
      rw [gc]
      nlinarith only [rawCard]
    · rw [ic]
      dsimp [K] at hn ⊢
      nlinarith
    · intro x; rw [ic,ic]
    · intro x
      change outsideFreq G x=outsideFreq G y
      have h1 := (oc x).1
      have h2 := (oc y).1
      omega
  · have hem : Fintype.card I=0 := Fintype.card_eq_zero_iff.mpr (not_nonempty_iff.mp hI)
    have : K=0 := hK.symm.trans hem
    dsimp [K] at this
    omega

end FranklCyclic
