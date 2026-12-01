module

public import MixLaw
public import Peel

@[expose] public section

namespace Frankl.Order
open Finset
variable {α : Type*} [DecidableEq α]

def cost (f : Finset α → α → ℝ) (P : Finset α) : List α → ℝ
  | [] => 0
  | i::xs => f P i + cost f (insert i P) xs

theorem cost_append (f : Finset α → α → ℝ) (P : Finset α) (xs ys : List α) :
    cost f P (xs++ys) = cost f P xs + cost f (finish P xs) ys := by
  induction xs generalizing P with
  | nil => simp [cost]
  | cons i xs ih => simp [cost,ih,add_assoc]

theorem cost_add (f g : Finset α → α → ℝ) (P : Finset α) (xs : List α) :
    cost (fun S i => f S i+g S i) P xs = cost f P xs+cost g P xs := by
  induction xs generalizing P with
  | nil => simp [cost]
  | cons i xs ih => simp only [cost,ih]; ring

theorem cost_congr {f g : Finset α → α → ℝ} {P : Finset α} {xs : List α}
    (read : Reads (fun S i => f S i=g S i) P xs) : cost f P xs=cost g P xs := by
  induction xs generalizing P with
  | nil => rfl
  | cons i xs ih => simp only [cost,read.2.1,ih read.2.2]

theorem cost_mono {f g : Finset α → α → ℝ} {P : Finset α} {xs : List α}
    (read : Reads (fun S i => f S i≤g S i) P xs) : cost f P xs≤cost g P xs := by
  induction xs generalizing P with
  | nil => rfl
  | cons i xs ih => exact add_le_add read.2.1 (ih read.2.2)

theorem reads_true {pred : Finset α → α → Prop} {P : Finset α} {xs : List α}
    (h : Reads pred P xs) : Reads (fun _ _ => True) P xs := reads_mono h (by intros; trivial)

end Order

namespace History
open Frankl.Order Finset Real
noncomputable section
variable {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
variable (p : Law Ω) (A : Ω → Finset α)

theorem walk {rho : ℝ} (f : Finset α → α → ℝ) (xs : List α) (P : Finset α)
    (path : Reads (fun S i => Advances p A rho S i (f S i)) P xs)
    (J : Coupling (state p A P)) (ctrl : J.Control rho) :
    ∃ K : Coupling (state p A (finish P xs)), K.Control rho ∧
      unionEntropy p A J+cost f P xs ≤ unionEntropy p A K := by
  induction xs generalizing P with
  | nil => rw [finish_nil,cost,add_zero]; exact ⟨J,ctrl,le_rfl⟩
  | cons i xs ih =>
    obtain ⟨K,ck,step⟩ := path.2.1 J ctrl
    obtain ⟨Z,cz,last⟩ := ih (insert i P) path.2.2 K ck
    rw [finish_cons,cost]
    exact ⟨Z,cz,by linarith only [step,last]⟩

theorem walk_input (xs : List α) (P : Finset α) (path : Reads (fun _ _ => True) P xs) :
    (state p A (finish P xs)).entropy = (state p A P).entropy + cost (input p A) P xs := by
  induction xs generalizing P with
  | nil => simp [cost]
  | cons i xs ih =>
    rw [finish_cons,ih _ path.2.2,input_step _ _ _ _ path.1,cost,add_assoc]

theorem initial_entropy : (state p A ∅).entropy=0 := by
  rw [state,obs_empty]
  have h : p.map (fun _ : Ω => (∅ : Finset α))=Law.point ∅ := by
    apply Law.eq_of_mean; intro g
    rw [Law.map_mean,Law.point_mean]
    exact p.mean_const _
  rw [h]; simp [Law.entropy,Law.point,apply_ite Real.negMulLog]

theorem full_budget (F : Finset (Finset α)) (nonempty : F.Nonempty) (closed : Closed F)
    (inF : ∀ a, A a∈F) (uniformH : (state p A univ).entropy=log F.card)
    {rho : ℝ} (hn : 0≤rho) (f : Finset α → α → ℝ) (xs : List α) (full : finish ∅ xs=univ)
    (steps : Reads (fun P i => Advances p A rho P i (f P i)) ∅ xs) :
    cost f ∅ xs ≤ cost (input p A) ∅ xs := by
  let Q := state p A ∅
  obtain ⟨K,_,gain⟩ := walk p A f xs ∅ steps Q.product (Q.product_control hn)
  have initial := (Q.product.law.map (fun s => s.1∪s.2)).entropy_nonneg
  change 0≤unionEntropy p A Q.product at initial
  have inputTotal := walk_input p A xs ∅ (reads_true steps)
  rw [full,uniformH,initial_entropy,zero_add] at inputTotal
  have top : unionEntropy p A K ≤ log F.card := by
    have g (U : Coupling (state p A (finish ∅ xs))) : unionEntropy p A U ≤ log F.card := by
      revert U; rw [full]; exact terminal_bound p A nonempty closed inF
    exact g K
  linarith only [gain,initial,inputTotal,top]

/-- High and middle steps may choose a rule separately in each actual fibre. At the
start of the low suffix their laws are combined so that a single low rule can use
the unconditional mean and entropy hypotheses. -/
theorem shared_budget (F : Finset (Finset α)) (nonempty : F.Nonempty) (closed : Closed F)
    (inF : ∀ a, A a∈F) (uniformH : (state p A univ).entropy=log F.card)
    (S : Finset α) (ys zs : List α) (full : finish (finish S ys) zs = univ)
    (early : Finset α → Finset α → α → ℝ) (late : Finset α → α → ℝ)
    (earlyPath : ∀ k, Reads (fun P i => Advances (fiberLaw p A S k) A 1 P i (early k P i)) S ys)
    (latePath : Reads (fun P i => Advances p A 1 P i (late P i)) (finish S ys) zs) :
    (state p A S).mean (fun k => cost (early k) S ys) + cost late (finish S ys) zs ≤
      cost (input p A) S ys+cost (input p A) (finish S ys) zs := by
  classical
  let P := finish S ys
  let q := state p A S
  have e (k : Finset α) : ∃ J : Coupling (state (fiberLaw p A S k) A P), J.Control 1 ∧
      cost (early k) S ys ≤ unionEntropy (fiberLaw p A S k) A J := by
    let root := (state (fiberLaw p A S k) A S).product
    obtain ⟨J,ctrl,gain⟩ := walk (fiberLaw p A S k) A (early k) ys S (earlyPath k) root
      (Law.product_control _ (by norm_num))
    have hn := (root.law.map (fun s => s.1∪s.2)).entropy_nonneg
    change 0≤unionEntropy (fiberLaw p A S k) A root at hn
    exact ⟨J,ctrl,by linarith only [hn,gain]⟩
  choose J ctrl earlyGain using e
  let join := merge p A S P J
  obtain ⟨K,ck,gain⟩ := walk p A late zs P latePath join (merge_control p A S P J ctrl)
  have avg := q.mean_mono earlyGain
  have blend := merge_entropy p A S P (show S⊆P from subset_union_left) J
  change unionEntropy p A join = q.entropy+_ at blend
  have topl (U : Coupling (state p A (finish P zs))) : unionEntropy p A U ≤ log F.card := by
    revert U; rw [show finish P zs = univ from full]; exact terminal_bound p A nonempty closed inF
  have h1 := walk_input p A ys S (reads_true (earlyPath ∅))
  have h2 := walk_input p A zs P (reads_true latePath)
  rw [show finish P zs=univ from full,uniformH] at h2
  change (state p A P).entropy=q.entropy+_ at h1
  change q.mean _ + _ ≤ _
  linarith only [avg,blend,gain,topl K,h1,h2]

end
end History
end Frankl
#print axioms Frankl.History.full_budget
#print axioms Frankl.History.shared_budget
