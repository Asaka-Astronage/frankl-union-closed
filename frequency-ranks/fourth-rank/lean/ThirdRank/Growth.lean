import ThirdRank.GridSound
import ThirdRank.Mixture

namespace NagelRank.Three
open Frankl Frankl.History Finset Real ThirdTable
noncomputable section
variable {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
variable {c : Certificate}

def ProductBound (c : Certificate) : Prop := ∀ {x y : ℝ},
  x ∈ Set.Icc (0:ℝ) 1 → y ∈ Set.Icc (0:ℝ) 1 → ValidAt c x y

private theorem gain_bound (p : Law Ω) (A : Ω → Finset α) (P : Finset α) (i : α)
    (slope : 0 ≤ c.slope) (cert : ProductBound c)
    (rare : (c.mu:ℝ) ≤ p.mean (Law.indicator ∘ bit A i)) :
    (c.ell:ℝ)*input p A P i ≤ independentGain p A P i := by
  let Q := state p A P
  let r := rate p A P i
  let e := binEntropy ∘ r
  let f := fun x => (c.slope:ℝ)*r x+(c.intercept:ℝ)
  have avg : (c.mu:ℝ) ≤ Q.mean r := by
    rw [← p.tower (obs A P) (Law.indicator ∘ bit A i)] at rare
    exact rare
  have en : 0 ≤ Q.mean e := Q.mean_nonneg fun a =>
    binEntropy_nonneg (rate_bounds p A P i a).1 (rate_bounds p A P i a).2
  have per := Q.product.mean_mono (f:=fun a b => f a*e b + e a*f b)
    (g:=fun a b => 2*binEntropy (r a*r b)) (fun a b => by
      rw [mul_comm (e a)]; exact cert (rate_bounds p A P i a) (rate_bounds p A P i b))
  rw [Coupling.mean_add,Coupling.mean_smul] at per
  change Q.product.cross f e + Q.product.cross e f ≤ _ at per
  rw [Q.product_cross,Q.product_cross,Law.product_mean] at per
  have fm : Q.mean f = (c.slope:ℝ)*Q.mean r+(c.intercept:ℝ) := by
    dsimp only [f]; rw [Q.mean_add,Q.mean_smul,Q.mean_const]
  have gain : (c.ell:ℝ) ≤ Q.mean f := by
    rw [fm,Certificate.intercept]; push_cast
    linarith only [mul_le_mul_of_nonneg_left avg ((Rat.cast_nonneg (K:=ℝ)).2 slope)]
  change (c.ell:ℝ)*Q.mean e ≤ Q.iid _
  nlinarith only [per,mul_le_mul_of_nonneg_right gain en]

private theorem projected_growth (p : Law Ω) (A : Ω → Finset α) (P : Finset α)
    (slope : 0 ≤ c.slope) (cert : ProductBound c)
    (rare : ∀ i ∈ P, (c.mu:ℝ) ≤ p.mean (Law.indicator ∘ bit A i)) :
    (c.ell:ℝ)*(state p A P).entropy ≤ unionEntropy p A (state p A P).product := by
  induction P using Finset.induction_on with
  | empty =>
    have he : (state p A ∅).entropy = 0 := by
      have eq : obs A (∅ : Finset α) = fun _ => ∅ := by funext a; simp [obs,trace]
      simp [state,eq,Law.map,Law.mix,Law.point,Law.entropy,Law.mean,mul_ite,p.total,apply_ite negMulLog]
    rw [he,mul_zero]; exact Law.entropy_nonneg _
  | insert i P fresh ih =>
    have z := product_step p A P i fresh
    rw [input_step p A P i fresh]
    linarith only [z,ih (fun j hj => rare j (mem_insert_of_mem hj)),
      gain_bound p A P i slope cert (rare i (mem_insert_self ..))]

private theorem map_self {X : Type*} [Fintype X] [DecidableEq X] (p : Law X) :
    p.map id = p := by
  apply Law.eq_of_mean; intro f; rw [Law.map_mean]; rfl

private theorem entropy_emb {X Y : Type*} [Fintype X] [Fintype Y] [Nonempty X]
    [DecidableEq X] [DecidableEq Y] (p : Law X) {f : X → Y} (hf : Function.Injective f) :
    (p.map f).entropy = p.entropy := by
  have eq : Function.invFun f ∘ f = id := funext (Function.leftInverse_invFun hf)
  have inv := (p.map f).entropy_map_le (Function.invFun f)
  rw [Law.map_comp,eq,map_self] at inv
  exact le_antisymm (p.entropy_map_le f) inv

theorem growth [Nonempty Ω] [DecidableEq Ω] (p : Law Ω) (A : Ω → Finset α)
    (op : Ω → Ω → Ω) (ai : Function.Injective A) (hom : ∀ x y, A (op x y) = A x ∪ A y)
    (slope : 0 ≤ c.slope) (cert : ProductBound c)
    (rare : ∀ i, (c.mu:ℝ) ≤ p.mean (Law.indicator ∘ bit A i)) :
    (c.ell:ℝ)*p.entropy ≤ (unionLaw p op).entropy := by
  have g := projected_growth p A univ slope cert (fun i _ => rare i)
  have st : state p A univ = p.map A := by
    apply congrArg p.map
    funext x; exact inter_univ (A x)
  unfold unionEntropy at g
  rw [st,entropy_emb p ai,← Coupling.product_map,Coupling.map_law,Law.map_comp] at g
  have eq : (fun s : Finset α × Finset α => s.1 ∪ s.2) ∘ (fun s : Ω × Ω => (A s.1,A s.2)) =
      A ∘ (fun z : Ω × Ω => op z.1 z.2) := by funext z; exact (hom ..).symm
  rw [eq,← Law.map_comp,entropy_emb _ ai] at g
  exact g

end
end NagelRank.Three
