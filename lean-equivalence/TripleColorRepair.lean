import TriplePairs

namespace FranklCyclic
open Finset
universe u
variable {Y : Type u} [Fintype Y] [DecidableEq Y]

private def colorPair (col : Y → Fin 3) (b : Y × Bool) : Finset (Fin 3) × Finset Y :=
  (if b.2 then coatom (col b.1) else univ, coatom b.1)

def colorRows (col : Y → Fin 3) : TraceRows (Fin 3) Y := univ.image (colorPair col)

private theorem colorPair_inj (col : Y → Fin 3) : Function.Injective (colorPair col) := by
  rintro ⟨y,b⟩ ⟨z,c⟩ he
  have hy : y = z := coatom_injective (congrArg Prod.snd he)
  subst z
  have h := congrArg Prod.fst he
  by_cases hb : b = c
  · simp [hb]
  · have hn : coatom (col y) ≠ univ := by
      intro eq
      have hm : col y ∈ coatom (col y) := eq ▸ mem_univ _
      simpa [coatom] using hm
    cases b <;> cases c <;> simp_all [colorPair]

theorem colorRows_card (col : Y → Fin 3) : (colorRows col).card = 2*Fintype.card Y := by
  simp [colorRows,card_image_of_injective _ (colorPair_inj col),Fintype.card_prod,Nat.mul_comm]

theorem colorRows_in (col : Y → Fin 3) (s : Fin 3) :
    insideFreq (colorRows col) s + (univ.filter fun y => col y = s).card = 2*Fintype.card Y := by
  let bad := (univ : Finset (Y × Bool)).filter fun p => s ∉ (colorPair col p).1
  have hb : bad = (univ.filter fun y => col y = s).image fun y => (y,true) := by
    ext ⟨y,b⟩
    cases b <;> simp [bad,colorPair,coatom] <;> grind
  have hbi : Function.Injective (fun y : Y => (y,true)) := fun _ _ h => (Prod.mk.inj h).1
  have hbc : bad.card = (univ.filter fun y => col y = s).card := by
    rw [hb,card_image_of_injective _ hbi]
  rw [insideFreq,colorRows,filter_image,card_image_of_injective _ (colorPair_inj col),← hbc]
  have h := card_filter_add_card_filter_not (s := (univ : Finset (Y × Bool)))
    (fun p => s ∈ (colorPair col p).1)
  simpa [bad,Fintype.card_prod,Nat.mul_comm] using h

theorem colorRows_out (col : Y → Fin 3) (y : Y) :
    outsideFreq (colorRows col) y + 2 = 2*Fintype.card Y := by
  let bad := (univ : Finset (Y × Bool)).filter fun p => y ∉ (colorPair col p).2
  have hb : bad = (univ : Finset Bool).image (Prod.mk y) := by
    ext ⟨z,b⟩
    simp [bad,colorPair,coatom] <;> grind
  have hbc : bad.card = 2 := by simp [hb,card_image_of_injective _ (Prod.mk_right_injective y)]
  rw [outsideFreq,colorRows,filter_image,card_image_of_injective _ (colorPair_inj col)]
  nth_rw 1 [← hbc]
  have h := card_filter_add_card_filter_not (s := (univ : Finset (Y × Bool)))
    (fun p => y ∈ (colorPair col p).2)
  simpa [bad,Fintype.card_prod,Nat.mul_comm] using h

theorem colorRows_disjoint (F : TraceRows (Fin 3) Y) (col : Y → Fin 3)
    (hfree : ∀ p ∈ F, ∀ y, p.2 ≠ coatom y) : Disjoint F (colorRows col) := by
  rw [disjoint_left]
  intro p hp hq
  obtain ⟨⟨y,b⟩, _, rfl⟩ := mem_image.mp hq
  exact hfree _ hp y rfl

theorem colorRows_closed (F : TraceRows (Fin 3) Y) (col : Y → Fin 3)
    (hF : TraceClosed F) (hfull : ∀ s, (s,univ) ∈ F) : TraceClosed (F ∪ colorRows col) := by
  have hu (B : Finset Y) (y : Y) : B ∪ coatom y = univ ∨ B ∪ coatom y = coatom y := by
    by_cases hy : y ∈ B
    · left; ext z; by_cases hz : z=y <;> simp_all [coatom]
    · right; ext z; by_cases hz : z=y <;> simp_all [coatom]
  have hs (A : Finset (Fin 3)) (y : Y) (b : Bool) :
      A ∪ (colorPair col (y,b)).1 = univ ∨ A ∪ (colorPair col (y,b)).1 = coatom (col y) := by
    cases b
    · simp [colorPair]
    · change A ∪ coatom (col y) = univ ∨ A ∪ coatom (col y) = coatom (col y)
      by_cases hy : col y ∈ A
      · left; ext z; by_cases hz : z=col y <;> simp_all [coatom]
      · right; ext z; by_cases hz : z=col y <;> simp_all [coatom]
  have hnew (p q : Finset (Fin 3) × Finset Y) (hq : q ∈ colorRows col) :
      (p.1∪q.1,p.2∪q.2) ∈ F ∪ colorRows col := by
    obtain ⟨⟨y,b⟩, _, rfl⟩ := mem_image.mp hq
    change (p.1 ∪ (colorPair col (y,b)).1,p.2 ∪ coatom y) ∈ _
    rcases hu p.2 y with ht|ht
    · rw [ht]; exact mem_union_left _ (hfull _)
    · rw [ht]
      rcases hs p.1 y b with h|h
      · rw [h]; exact mem_union_right _ (mem_image.mpr ⟨(y,false),mem_univ _,rfl⟩)
      · rw [h]; exact mem_union_right _ (mem_image.mpr ⟨(y,true),mem_univ _,rfl⟩)
  intro p hp q hq
  rcases mem_union.mp hq with hq0|hq0
  · rcases mem_union.mp hp with hp0|hp0
    · exact mem_union_left _ (hF p hp0 q hq0)
    · simpa [union_comm] using hnew q p hp0
  · exact hnew p q hq0

theorem colorRows_coatom_trace (F : TraceRows (Fin 3) Y) (col : Y → Fin 3)
    (hfree : ∀ p ∈ F, ∀ y, p.2 ≠ coatom y) (y : Y) (s : Finset (Fin 3)) :
    (s,coatom y) ∈ F ∪ colorRows col ↔ s=univ ∨ s=coatom (col y) := by
  constructor
  · intro h
    rcases mem_union.mp h with h0|h0
    · exact (hfree _ h0 y rfl).elim
    · obtain ⟨⟨z,b⟩, _, he⟩ := mem_image.mp h0
      have hez : z=y := coatom_injective (congrArg Prod.snd he)
      subst z
      have h := congrArg Prod.fst he
      cases b <;> simp_all [colorPair]
  · rintro (rfl|rfl)
    · exact mem_union_right _ (mem_image.mpr ⟨(y,false),mem_univ _,rfl⟩)
    · exact mem_union_right _ (mem_image.mpr ⟨(y,true),mem_univ _,rfl⟩)

theorem colorRepair_counts (F : TraceRows (Fin 3) Y) (col : Y → Fin 3)
    (hfree : ∀ p ∈ F, ∀ y, p.2 ≠ coatom y) :
    (∀ x, insideFreq (F ∪ colorRows col) x + (univ.filter fun y => col y=x).card =
      insideFreq F x+2*Fintype.card Y) ∧
    (∀ y, outsideFreq (F ∪ colorRows col) y+2=outsideFreq F y+2*Fintype.card Y) := by
  have hd := colorRows_disjoint F col hfree
  constructor
  · intro x
    change ((F ∪ colorRows col).filter _).card + _ = _
    rw [filter_union,card_union_of_disjoint (hd.mono (filter_subset _ _) (filter_subset _ _))]
    change insideFreq F x + insideFreq (colorRows col) x + _ = _
    have := colorRows_in col x
    omega
  · intro y
    change ((F ∪ colorRows col).filter _).card + _ = _
    rw [filter_union,card_union_of_disjoint (hd.mono (filter_subset _ _) (filter_subset _ _))]
    change outsideFreq F y + outsideFreq (colorRows col) y + _ = _
    have := colorRows_out col y
    omega

theorem colorRepair_regular (F : TraceRows (Fin 3) Y) (col : Y → Fin 3) (s e m : ℕ)
    (hfree : ∀ p ∈ F, ∀ y, p.2 ≠ coatom y)
    (hi : ∀ x, insideFreq F x = s) (ho : ∀ y, outsideFreq F y = e)
    (hcol : ∀ x, (univ.filter fun y => col y = x).card = m)
    (hdelta : e+m=s+2) :
    (∀ x, insideFreq (F ∪ colorRows col) x + m = s+2*Fintype.card Y) ∧
    (∀ y, outsideFreq (F ∪ colorRows col) y + m = s+2*Fintype.card Y) := by
  obtain ⟨hin,hout⟩ := colorRepair_counts F col hfree
  constructor
  · intro x; simpa [hi,hcol] using hin x
  · intro y; have h := hout y; rw [ho] at h; omega

#print axioms colorRepair_regular
end FranklCyclic
