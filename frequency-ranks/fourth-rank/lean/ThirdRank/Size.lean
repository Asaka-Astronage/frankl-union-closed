import ThirdRank.Growth
import ThirdRank.Cap
import Rank.Cells

namespace NagelRank.Three
open Finset Frankl Real ThirdTable
noncomputable section
variable {α : Type*} [DecidableEq α]

private theorem uniform_count {β : Type*} (s : Finset β) [Nonempty ↥s]
    (P : β → Prop) [DecidablePred P] :
    (Law.uniform ↥s).mean (fun i => if P i.val then 1 else 0) = ((s.filter P).card:ℝ)/s.card := by
  unfold Law.mean
  simp only [Law.uniform,Fintype.card_coe,← mul_sum]
  rw [← s.sum_subtype (fun _ => Iff.rfl) (fun x => if P x then (1:ℝ) else 0),sum_boole]
  ring

private theorem absent_bound {c : Certificate} {m d a : ℕ} (hc : Checked c) (cov : Covers c m)
    (parts : a+d=m) (deg : 11*d ≤ 4*(m+4)) :
    (c.mu:ℝ) ≤ (c.r:ℝ)+(1-(c.r:ℝ))*((a:ℝ)/m) := by
  have f0 := hc.1
  have cm := cov.1
  have p : (0:ℝ) < c.first := by exact_mod_cast f0
  have mp : (0:ℝ) < m := by exact_mod_cast f0.trans_le cm
  have pp : (a:ℝ)+(d:ℝ)=m := by exact_mod_cast parts
  have inequality : (c.first:ℝ)*(11*(d:ℝ)) ≤ 4*((c.first:ℝ)+4)*m := by
    have hz : 11*(d:ℝ) ≤ 4*((m:ℝ)+4) := by exact_mod_cast deg
    have le : (c.first:ℝ) ≤ m := by exact_mod_cast cm
    nlinarith only [mul_le_mul_of_nonneg_left hz p.le,le]
  have frac : (d:ℝ)/m ≤ 4*((c.first:ℝ)+4)/(11*(c.first:ℝ)) := by
    apply (div_le_div_iff₀ mp (by positivity)).2
    linarith only [inequality]
  have sum : (a:ℝ)/m+(d:ℝ)/m=1 := by rw [← add_div,pp,div_self mp.ne']
  have r1 := (real_params hc).2.1
  rw [Certificate.mu]; push_cast
  linear_combination (1-(c.r:ℝ))*frac - (1-(c.r:ℝ))*sum

/-- Nonempty traces are sampled by drawing uniformly from the rows meeting L. -/
theorem size_bound_of_products (products : ∀ c ∈ certs, 0 ≤ c.slope ∧ ProductBound c)
    (F : Family α) (closed : Closed F) (L : Finset α) (heads : ((support F) \ L).card = 2)
    (rare : ∀ i ∈ L, 11*degree F i ≤ 4*F.card) : F.card ≤ 63 := by
  classical
  let G := F.filter (fun A => (A ∩ L).Nonempty)
  have splitRows : G.card + (cell F L ∅).card = F.card := by
    simpa only [G,cell,not_nonempty_iff_eq_empty] using
      card_filter_add_card_filter_not (s:=F) (fun A => (A ∩ L).Nonempty)
  have emptyBound := cell_card_le F L ∅
  rw [heads] at emptyBound
  suffices G.card < 60 by omega
  by_contra! big
  obtain ⟨c,mem,cov⟩ := cover big
  have hc := entropyCertificatesChecked c mem
  have cert := products c mem
  have gn : G.Nonempty := card_pos.mp (by omega)
  let : Nonempty ↥G := gn.to_subtype
  have sub : G ⊆ F := filter_subset ..
  have gc : Closed G := by
    intro x hx y hy
    have p := mem_filter.mp hx
    have q := mem_filter.mp hy
    apply mem_filter.mpr ⟨closed _ p.1 _ q.1,?_⟩
    rw [union_inter_distrib_right]; exact p.2.mono subset_union_left
  have gs : support G ⊆ support F := by
    intro i hi
    obtain ⟨A,hA,hi⟩ := mem_biUnion.mp hi
    exact mem_biUnion.mpr ⟨A,sub hA,hi⟩
  have outer : 2^((support G) \ L).card ≤ 4 := by
    have n := card_le_card (sdiff_subset_sdiff_left L gs)
    rw [heads] at n
    exact Nat.pow_le_pow_right (by decide) n
  let X := ↥(traces G L)
  let f : ↥G → X := fun A => ⟨A.val ∩ L,mem_image.mpr ⟨_,A.property,rfl⟩⟩
  let p := (Law.uniform ↥G).map f
  let op : X → X → X := fun x y => ⟨x.val ∪ y.val,traces_closed gc L _ x.property _ y.property⟩
  let k : X → ℕ := fun x => (cell G L x.val).card
  have rangeK (x : X) : k x ∈ Icc 1 4 := mem_Icc.mpr
    ⟨one_le_card.mpr (mem_traces.mp x.property),(cell_card_le ..).trans outer⟩
  have mass (x : X) : p.mass x = (k x:ℝ)/G.card := by
    rw [Law.mass_eq_indicator,Law.map_mean]
    convert uniform_count G (fun A => A ∩ L = x.val) using 2
    · funext a; apply if_congr (show f a = x ↔ _ from Subtype.ext_iff) <;> rfl
    · rfl
  apply entropy_exclusion p op k hc cov (card_pos.mpr gn) rangeK mass
  · intro x y
    exact (cell_mul G gc L x.val y.val).trans (Nat.mul_le_mul_right _ outer)
  intro hr
  let A : X → Finset ↥L := fun x => x.val.subtype (· ∈ L)
  have inside (x : X) : x.val ⊆ L := by
    obtain ⟨B,_,h⟩ := mem_image.mp x.property; rw [← h]; exact inter_subset_right
  have recover (x : X) : (A x).map (Function.Embedding.subtype (· ∈ L)) = x.val :=
    subtype_map_of_mem (inside x)
  have ai : Function.Injective A := by
    intro x y h; exact Subtype.ext ((recover x).symm.trans ((congrArg _ h).trans (recover y)))
  have nonemptyA (x : X) : A x ≠ ∅ := by
    intro eq
    have z := recover x
    rw [eq,map_empty] at z
    obtain ⟨B,hB,trace⟩ := mem_image.mp x.property
    exact (mem_filter.mp hB).2.ne_empty (trace.trans z.symm)
  let obs : Option X → Finset ↥L := fun z => z.elim ∅ A
  have obsInj : Function.Injective obs := by
    intro x y eq
    cases x <;> cases y
    · rfl
    · exact False.elim (nonemptyA _ eq.symm)
    · exact False.elim (nonemptyA _ eq)
    · exact congrArg some (ai eq)
  have memA (i : ↥L) (x : X) : i ∈ A x ↔ i.val ∈ x.val := Finset.mem_subtype
  have hom (x y : Option X) : obs (liftUnion op x y) = obs x ∪ obs y := by
    cases x <;> cases y <;> simp [obs,liftUnion]
    ext v; simp only [mem_union,memA,op]
  apply growth (pad p c.r hr) obs (liftUnion op) obsInj hom cert.1 cert.2
  intro i
  rw [pad_mean]
  have atNone : (Law.indicator ∘ History.bit obs i) none = 1 := by
    simp [History.bit,History.absent,Law.indicator,obs]
  rw [atNone,mul_one,Law.map_mean]
  have eq : (fun x => (Law.indicator ∘ History.bit obs i) (some x)) ∘ f =
      fun a : ↥G => if i.val ∉ a.val then (1:ℝ) else 0 := by
    funext a; by_cases h : i.val ∈ a.val <;>
      simp [Function.comp_def,History.bit,History.absent,Law.indicator,obs,memA,f,h,i.property]
  rw [eq,uniform_count G (fun A => i.val ∉ A)]
  have parts := card_filter_add_card_filter_not (s:=G) (i.val ∈ ·)
  have deg_le : degree G i.val ≤ degree F i.val := card_le_card (filter_subset_filter _ sub)
  have deg := rare i.val i.property
  apply absent_bound hc cov (d:=degree G i.val) <;> unfold degree at * <;> omega

end
end NagelRank.Three
