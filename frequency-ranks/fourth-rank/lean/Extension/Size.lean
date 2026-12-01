import Rank.Cells
import Extension.Growth
import Extension.Cap

namespace NagelRank.Five
open Finset Frankl Real
noncomputable section
variable {α : Type*} [DecidableEq α]

private theorem uniform_count {β : Type*} (s : Finset β) [Nonempty ↥s]
    (P : β → Prop) [DecidablePred P] :
    (Law.uniform ↥s).mean (fun i => if P i.val then 1 else 0) = ((s.filter P).card:ℝ)/s.card := by
  unfold Law.mean
  simp only [Law.uniform,Fintype.card_coe,← mul_sum]
  rw [← s.sum_subtype (fun _ => Iff.rfl) (fun x => if P x then (1:ℝ) else 0),sum_boole]
  ring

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

theorem size_bound (F : Family α) (closed : Closed F) (ne : F.Nonempty)
    (L : Finset α) (heads : ((support F) \ L).card = 4)
    (rare : ∀ i ∈ L, 22*degree F i ≤ 5*F.card) : F.card < 150 := by
  classical
  let X := ↥(traces F L)
  let f : ↥F → X := fun A => ⟨A.val ∩ L,mem_image.mpr ⟨_,A.property,rfl⟩⟩
  let : Nonempty ↥F := ne.to_subtype
  let : Nonempty X := ⟨f (Classical.arbitrary ↥F)⟩
  let p := (Law.uniform ↥F).map f
  let op : X → X → X := fun x y => ⟨x.val ∪ y.val,traces_closed closed L _ x.property _ y.property⟩
  let k : X → ℕ := fun x => (cell F L x.val).card
  have rangeK (x : X) : k x ∈ Icc 1 16 := by
    exact mem_Icc.mpr ⟨one_le_card.mpr (mem_traces.mp x.property),by
      simpa [k,heads] using cell_card_le F L x.val⟩
  have pm (x : X) : p.mass x = (k x:ℝ)/F.card := by
    rw [Law.mass_eq_indicator,Law.map_mean]
    convert uniform_count F (fun A => A ∩ L = x.val) using 2
    · funext a; apply if_congr (show f a = x ↔ _ from Subtype.ext_iff) <;> rfl
    · rfl
  apply entropy_cap p op k F.card (card_pos.mpr ne) rangeK pm
  · intro x y; simpa [k,op,heads] using cell_mul F closed L x.val y.val
  let A : X → Finset ↥L := fun x => x.val.subtype (· ∈ L)
  have ai : Function.Injective A := by
    have recover (x : X) : (A x).map (Function.Embedding.subtype (· ∈ L)) = x.val := by
      apply subtype_map_of_mem
      obtain ⟨B,_,h⟩ := mem_image.mp x.property
      rw [← h]; exact inter_subset_right
    intro x y h; exact Subtype.ext ((recover x).symm.trans ((congrArg _ h).trans (recover y)))
  have memA (i : ↥L) (x : X) : i ∈ A x ↔ i.val ∈ x.val := Finset.mem_subtype
  have hom (x y : X) : A (op x y) = A x ∪ A y := by ext v; simp only [mem_union,memA,op]
  have absent (i : ↥L) : 17/22 ≤ p.mean (Law.indicator ∘ History.bit A i) := by
    rw [Law.map_mean]
    have eq : (Law.indicator ∘ History.bit A i) ∘ f =
        fun a : ↥F => if i.val ∉ a.val then (1:ℝ) else 0 := by
      funext a; by_cases h : i.val ∈ a.val <;>
        simp [Function.comp_def,History.bit,History.absent,Law.indicator,memA,f,h,i.property]
    rw [eq,uniform_count F (fun A => i.val ∉ A)]
    have sum := card_filter_add_card_filter_not (s:=F) (i.val ∈ ·)
    have d := rare i.val i.property
    unfold degree at d
    apply (le_div_iff₀ (by exact_mod_cast card_pos.mpr ne : (0:ℝ)<F.card)).2
    have hz : (17:ℝ)*F.card ≤ 22*((F.filter (i.val ∉ ·)).card:ℝ) := by
      exact_mod_cast (by omega : 17*F.card ≤ 22*(F.filter (i.val ∉ ·)).card)
    linarith
  have growth := projected_growth p A univ (fun i _ => absent i)
  have st : History.state p A univ = p.map A := by
    apply congrArg p.map
    funext x; exact inter_univ (A x)
  unfold History.unionEntropy at growth
  rw [st,entropy_emb p ai,← Coupling.product_map,Coupling.map_law,Law.map_comp] at growth
  let Q := p.product.law.map (fun z => op z.1 z.2)
  have eq : (fun s : Finset ↥L × Finset ↥L => s.1 ∪ s.2) ∘ (fun s : X × X => (A s.1,A s.2)) =
      A ∘ (fun z : X × X => op z.1 z.2) := by funext z; exact (hom ..).symm
  rw [eq,← Law.map_comp,entropy_emb _ ai] at growth
  norm_num [Weight.ell] at growth ⊢
  exact growth

end
end NagelRank.Five
#print axioms NagelRank.Five.size_bound
