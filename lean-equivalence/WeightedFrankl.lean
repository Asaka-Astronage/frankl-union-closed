import IsotonePower
import Preparing

namespace WeightedPower
open Finset FranklCyclic
variable {X : Type*} [Fintype X] [DecidableEq X]

private def rotateSlots {L : Type*} {k : ℕ} (π : Equiv.Perm (Fin k)) :
    Equiv.Perm (Fin k → L) where
  toFun u := u ∘ π
  invFun u := u ∘ π.symm
  left_inv u := by ext i; simp
  right_inv u := by ext i; simp

private theorem at_slot {L : Type*} [Fintype L] (w : L → ℕ) (t k : ℕ) (g : L → ℚ) (j : Fin k) :
    let U := (univ : Finset (Fin k → L)).filter (fun u => t≤∏ i, w (u i))
    ∑ u∈U, statistic g u=(k : ℚ)*∑ u∈U, g (u j) := by
  let U := (univ : Finset (Fin k → L)).filter (fun u => t≤∏ i, w (u i))
  have hh (i : Fin k) : ∑ u∈U, g (u i)=∑ u∈U, g (u j) := by
    let π := Equiv.swap j i
    apply sum_equiv (rotateSlots (L:=L) π)
    · intro u
      change u∈U ↔ u ∘ π∈U
      simp [U,Function.comp_def,word_perm w π u]
    · intro u _
      change g (u i)=g (u (π j))
      simp [π]
  change (∑ u∈U, ∑ i, g (u i))=_
  rw [sum_comm]
  simp_rw [hh]
  simp [U]

/-- Integer isotone member weights giving a strict counterexample imply an
ordinary finite counterexample on k disjoint copies of the same coordinates.
The new family is an upper subset of the k-fold product of the original. -/
theorem integer_counter_presented (F : Finset (Finset X)) (hF : Closed F) (hTop : univ∈F)
    (w : F → ℕ) (mono : Monotone w) (W : ℕ) (hW : ∑ r, w r=W) (hw : 0<W)
    (strict : ∀ x : X, 2*(∑ r : F, if x∈(r : Finset X) then w r else 0)<W) (k : ℕ)
    (hlarge : 4*Fintype.card X*W^2<k) (hk : 0<k) :
    ∃ A : Finset (Finset (Fin k × X)), Closed A ∧ univ∈A ∧
      (∀ z : Fin k × X, 2*freq A z<A.card) ∧
      (∀ a∈A, ∀ v : Fin k → F, a⊆flattenRow (fun i => (v i : Finset X)) →
        flattenRow (fun i => (v i : Finset X))∈A) ∧
      ∀ a∈A, ∃ v : Fin k → F, a=flattenRow (fun i => (v i : Finset X)) := by
  classical
  let b := fun (x : X) (r : F) => if x∈(r : Finset X) then (1:ℚ) else 0
  let μ := fun x : X => (∑ r : F, if x∈(r : Finset X) then (w r : ℚ) else 0)/(W : ℚ)
  let δ := 1/(2*(W : ℚ))
  have hwq : 0<(W : ℚ) := by exact_mod_cast hw
  have hg (x : X) : μ x+δ≤1/2 := by
    have hi : 2*(∑ r : F, if x∈(r : Finset X) then w r else 0)+1≤W := strict x
    have hq : 2*(∑ r : F, if x∈(r : Finset X) then (w r : ℚ) else 0)+1≤(W : ℚ) := by
      exact_mod_cast hi
    change _ / (W : ℚ) + 1 / (2*(W : ℚ)) ≤ 1/2
    set s := ∑ r : F, if x∈(r : Finset X) then (w r : ℚ) else 0 with hs
    change s / (W : ℚ) + 1 / (2*(W : ℚ)) ≤ 1/2
    field_simp; linarith
  have hc : (Fintype.card X : ℚ)<k*δ^2 := by
    have hq : 4*(Fintype.card X : ℚ)*(W : ℚ)^2<(k : ℚ) := by exact_mod_cast hlarge
    dsimp [δ]; field_simp; nlinarith
  obtain ⟨t,ht,hu,hmean⟩ := good_level w W hW hw b
    (fun x a => by dsimp [b]; split <;> simp) μ (fun x => by
      dsimp [b,μ]; rw [sum_div]; apply sum_congr rfl; intro r _; split <;> simp_all) δ hg
    (by dsimp [δ]; positivity) k hc hk
  let U := (univ : Finset (Fin k → F)).filter (fun u => t≤∏ i, w (u i))
  let pack := fun u : Fin k → F => flattenRow (fun i => (u i : Finset X))
  let A := U.image pack
  have inj : Function.Injective pack := by
    intro u v h
    have he := flattenRow_injective h
    funext i; exact Subtype.ext (congrFun he i)
  have upward {u v : Fin k → F} (h : u∈U) (hle : u≤v) : v∈U :=
    mem_filter.mpr ⟨mem_univ _,(mem_filter.mp h).2.trans (word_mono w mono hle)⟩
  have top : (fun _ : Fin k => (⟨univ,hTop⟩ : F))∈U := by
    obtain ⟨u,hh⟩ := hu
    exact upward hh (fun i => Finset.subset_univ _)
  refine ⟨A,?_,?_,?_,?_,?_⟩
  · intro a ha c hc'
    obtain ⟨u,hu,rfl⟩ := mem_image.mp ha
    obtain ⟨v,hv,rfl⟩ := mem_image.mp hc'
    let z := fun i => (⟨(u i : Finset X)∪(v i : Finset X),hF _ (u i).2 _ (v i).2⟩ : F)
    refine mem_image.mpr ⟨z,upward hu (v:=z) (fun _ => subset_union_left),?_⟩
    ext ⟨i,x⟩; simp [pack,z,flattenRow]
  · refine mem_image.mpr ⟨_,top,?_⟩; ext ⟨i,x⟩; simp [pack,flattenRow]
  · rintro ⟨j,x⟩
    have h := hmean x
    rw [at_slot w t k (b x) j] at h
    have hfreq : (∑ u∈U, b x (u j))=(freq A (j,x) : ℚ) := by
      simp only [b,sum_boole]
      congr 1
      unfold freq
      dsimp only [A]
      rw [filter_image,card_image_of_injective _ inj]
      congr 1; ext u; simp [pack,flattenRow]
    have cardA : A.card=U.card := card_image_of_injective _ inj
    change (k : ℚ)*(∑ u∈U, b x (u j))<(U.card : ℚ)*k/2 at h
    rw [hfreq,←cardA] at h
    have hp : 0<(k : ℚ) := by exact_mod_cast hk
    have goal : (2 : ℚ)*(freq A (j,x) : ℚ)<(A.card : ℚ) := by
      by_contra! hn; nlinarith [mul_le_mul_of_nonneg_left hn hp.le]
    exact_mod_cast goal
  · intro a ha v hv
    obtain ⟨u,hu,rfl⟩ := mem_image.mp ha
    refine mem_image.mpr ⟨v,upward hu ?_,rfl⟩
    intro i x hx
    have hi : (i,x)∈pack u := by simpa [pack,flattenRow] using hx
    simpa [flattenRow] using hv hi

  · intro a ha
    obtain ⟨v,_,rfl⟩ := mem_image.mp ha
    exact ⟨v,rfl⟩

theorem integer_counter (F : Finset (Finset X)) (hF : Closed F) (hTop : univ∈F)
    (w : F → ℕ) (mono : Monotone w) (W : ℕ) (hW : ∑ r, w r=W) (hw : 0<W)
    (strict : ∀ x : X, 2*(∑ r : F, if x∈(r : Finset X) then w r else 0)<W) (k : ℕ)
    (hlarge : 4*Fintype.card X*W^2<k) (hk : 0<k) :
    ∃ A : Finset (Finset (Fin k × X)), Closed A ∧ univ∈A ∧
      (∀ z : Fin k × X, 2*freq A z<A.card) ∧
      ∀ a∈A, ∀ v : Fin k → F, a⊆flattenRow (fun i => (v i : Finset X)) →
        flattenRow (fun i => (v i : Finset X))∈A := by
  obtain ⟨A,hc,ht,hs,hu,_⟩ := integer_counter_presented F hF hTop w mono W hW hw strict k hlarge hk
  exact ⟨A,hc,ht,hs,hu⟩

#print axioms integer_counter_presented
#print axioms integer_counter
end WeightedPower
