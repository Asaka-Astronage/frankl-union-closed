import FranklEquivalence

namespace FranklCyclic
open Finset
universe u

theorem exact_half_triple_seed {X : Type u} [Fintype X] [DecidableEq X] [Nonempty X]
    (H : Finset (Finset X)) (hH : Closed H) (ht : univ ∈ H) (h0 : ∅ ∉ H)
    (hf : ∀ x, 2*freq H x=H.card) :
    ∃ (Y : Type u) (_ : Fintype Y) (_ : DecidableEq Y) (_ : Nonempty Y) (F : Finset (Finset Y))
      (a : ℕ), 4≤a ∧ F.card=2*a+1 ∧ Closed F ∧ univ ∈ F ∧ ∅ ∈ F ∧ ∀ y, freq F y=a := by
  classical
  let x : X := Classical.choice inferInstance
  have hpos : 0 < freq H x := card_pos.mpr ⟨univ, mem_filter.mpr ⟨ht,mem_univ x⟩⟩
  have hM : 2≤H.card := by have := hf x; omega
  let G := powerFamily H 4
  let a := freq H x * H.card^3
  have hga : 2*a=H.card^4 := by dsimp [a]; rw [← Nat.mul_assoc,hf x]; ring
  have h4 : 4≤a := by
    have h16 : 16≤H.card^4 := Nat.pow_le_pow_left hM 4
    omega
  have ht' : univ ∈ G := by
    exact mem_image.mpr ⟨fun _ => univ, Fintype.mem_piFinset.mpr fun _ => ht,by ext ⟨j,y⟩; simp [flattenRow]⟩
  have h0' : ∅ ∉ G := by
    intro hg
    obtain ⟨w,hw,he⟩ := mem_image.mp hg
    have hwe : w (0 : Fin 4)=∅ := by
      ext y
      have hn : ((0 : Fin 4),y) ∉ flattenRow w := by rw [he]; simp
      simpa [flattenRow] using hn
    exact h0 (hwe ▸ (Fintype.mem_piFinset.mp hw (0 : Fin 4)))
  let F := insert ∅ G
  refine ⟨Fin 4 × X,inferInstance,inferInstance,inferInstance,F,a,h4,?_,
    closed_insert_empty G (powerFamily_closed H 4 hH),mem_insert_of_mem ht',mem_insert_self _ _,?_⟩
  · rw [show F=insert ∅ G from rfl,card_insert_of_notMem h0',powerFamily_card,hga]
  · rintro ⟨j,y⟩
    have he : freq F (j,y)=freq G (j,y) := by simp [F,freq,filter_insert]
    have hfy : freq H y=freq H x := by have := hf y; have := hf x; omega
    rw [he,powerFamily_freq H 3 j y,hfy]

/-- Choose a power with the required alphabet size and enough room for all exterior coordinates. -/
theorem triple_letters {Y : Type u} [Fintype Y] [DecidableEq Y] [Nonempty Y]
    (F : Finset (Finset Y)) (a N : ℕ) (ha : 4≤a) (hcard : F.card=2*a+1)
    (hF : Closed F) (ht : univ ∈ F) (h0 : ∅ ∈ F) (hf : ∀ y, freq F y=a) :
    ∃ (X : Type u) (_ : Fintype X) (_ : DecidableEq X) (_ : Nonempty X) (U : Finset (Finset X))
      (h f : ℕ), Closed U ∧ univ∈U ∧ U.card=h+1 ∧ (∀ x, freq U x=f) ∧
      1≤f ∧ (2*a+1)*f=a*(h+1) ∧ 40*4^(4*a+3)+40≤h ∧
      (4*a+3)*Fintype.card X≤h^2 ∧ N≤Fintype.card X := by
  let K := 4*a+3
  let z := 40*4^K+40+K*Fintype.card Y+N
  let U := powerFamily F (z+1)
  let f := a*F.card^z
  let h := F.card^(z+1)-1
  have h2 : 2≤F.card := by omega
  have hz : z+1≤h := by
    have hpow : z+1< F.card^(z+1) := (Nat.lt_two_pow_self (n := z+1)).trans_le (Nat.pow_le_pow_left h2 _)
    dsimp [h]; omega
  have hUp : U.card=h+1 := by rw [powerFamily_card]; dsimp [h]; have := Nat.one_le_pow (z+1) F.card (by omega : 0<F.card); omega
  have hY : 1≤Fintype.card Y := Fintype.card_pos
  have huN : N≤(z+1)*Fintype.card Y := by
    have h' := Nat.mul_le_mul_left (z+1) hY
    dsimp [z] at *; omega
  have hKn : K*Fintype.card Y≤h := by dsimp [z] at hz; omega
  have hKn' : K*((z+1)*Fintype.card Y)≤h^2 := by
    have hm := Nat.mul_le_mul hKn hz
    nlinarith only [hm]
  have hUpow : h+1=F.card^(z+1) := hUp.symm.trans (powerFamily_card _ _)
  have hf1 : 1≤f := by
    have h1 := Nat.one_le_pow z F.card (by omega)
    dsimp [f]; nlinarith
  refine ⟨Fin (z+1) × Y,inferInstance,inferInstance,inferInstance,U,h,f,powerFamily_closed F _ hF,
    (powerFamily_has_bounds F _ h0 ht).2,hUp,?_,hf1,?_,?_,?_,?_⟩
  · rintro ⟨j,y⟩; rw [powerFamily_freq F z j y,hf y]
  · rw [hUpow,← hcard]
    dsimp [f]; ring
  · dsimp [z,K] at hz; omega
  · simpa [Fintype.card_prod,K] using hKn'
  · simpa [Fintype.card_prod] using huN

end FranklCyclic
