module

public import Nodal

@[expose] public section

namespace Frankl
open Finset Real GridRounding
noncomputable section
namespace Law
variable {Ω K T : Type*} [Fintype Ω] [Fintype K] [Fintype T] [DecidableEq K] [DecidableEq T]

theorem restricted_map_mass (p : Law Ω) (f : Ω → K) (coarse : K → T) (k : T) (h : K) :
    (p.map (coarse ∘ f)).mass k * ((p.given (coarse ∘ f) k).map f).mass h =
      if coarse h=k then (p.map f).mass h else 0 := by
  rw [map_mass (p.given _ _),mul_sum,map_mass p f]
  by_cases hk : coarse h=k
  · rw [if_pos hk]
    apply sum_congr rfl; intro w _
    by_cases e : f w=h
    · simp only [if_pos e,p.mass_given,Function.comp_apply,e,hk,if_true]
    · simp [e]
  · rw [if_neg hk]
    apply sum_eq_zero; intro w _
    by_cases e : f w=h
    · rw [if_pos e,p.mass_given]; simp [e,hk]
    · simp [e]

/-- Within a positive fine history, further conditioning on its already determined
coarse label leaves the conditional distribution unchanged. -/
theorem given_inside_fiber (p : Law Ω) (f : Ω → K) (coarse : K → T) (k : T) (h : K)
    (pos : 0<((p.given (coarse ∘ f) k).map f).mass h) :
    (p.given (coarse ∘ f) k).given f h = p.given f h := by
  let P := p.given (coarse ∘ f) k
  let w := (p.map (coarse ∘ f)).mass k
  by_cases hz : w=0
  · have e : p.given (coarse ∘ f) k=p := dif_pos hz
    rw [e]
  have total := p.restricted_map_mass f coarse k h
  change w*(P.map f).mass h = _ at total
  have wp : 0<w := lt_of_le_of_ne ((p.map _).nonneg k) (Ne.symm hz)
  have belongs : coarse h=k := by
    by_contra ne; rw [if_neg ne] at total; exact (mul_pos wp pos).ne' total
  rw [if_pos belongs] at total
  apply ext_mass; intro i
  apply mul_left_cancel₀ (mul_pos wp pos).ne'
  change (w*(P.map f).mass h)*(P.given f h).mass i = (w*(P.map f).mass h)*(p.given f h).mass i
  rw [mul_assoc,P.mass_given,total,p.mass_given]
  by_cases e : f i=h
  · simp only [if_pos e]
    change (p.map (coarse ∘ f)).mass k*(p.given (coarse ∘ f) k).mass i=_
    rw [p.mass_given]; simp [Function.comp_def,e,belongs]
  · simp [e]

theorem mean_congr_pos (p : Law Ω) {f g : Ω → ℝ} (eq : ∀ i, 0<p.mass i→f i=g i) :
    p.mean f=p.mean g := by
  apply sum_congr rfl; intro i _
  rcases (p.nonneg i).eq_or_lt with h | h
  · simp [← h]
  · rw [eq i h]

omit [DecidableEq K] in
theorem mean_comm (p : Law Ω) (v : Law K) (f : Ω → K → ℝ) :
    p.mean (fun i => v.mean (f i))=v.mean (fun j => p.mean (fun i => f i j)) := by
  unfold mean; simp only [mul_sum]; rw [sum_comm]
  apply sum_congr rfl; intro j _; apply sum_congr rfl; intro i _; ring

omit [DecidableEq K] in
theorem iid_mix (p : Law Ω) (v : Ω → Law K) (f : K → K → ℝ) :
    (p.mix v).iid f=p.iid (fun i j => (v i).mean (fun n => (v j).mean (f n))) := by
  simp only [iid,mix_mean]
  congr 1; funext i
  exact mean_comm .. 

end Law
namespace History
variable {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
variable (p : Law Ω) (A : Ω → Finset α) (P : Finset α) (i : α)

theorem actual_fiber_nodes {S : Finset α} (sub : S⊆P) (k : Finset α) :
    nodes (fiberLaw p A S k) A P i = fiberNodes p A P i S k := by
  apply Law.eq_of_mean; intro g
  rw [nodes_mean,fiber_node_mean]
  apply Law.mean_congr_pos; intro w pw
  let h := obs A P w
  have ph := pw.trans_le ((fiberLaw p A S k).mass_le_map (obs A P) w)
  have nested : (fiberLaw p A S k).given (obs A P) h = p.given (obs A P) h := by
    have e := p.given_inside_fiber (obs A P) (trace S) k h
    rw [trace_refine A sub] at e
    exact e ph
  have eq : rate (fiberLaw p A S k) A P i h=rate p A P i h := by
    unfold rate Law.rate; rw [nested]
  change (cell (rate (fiberLaw p A S k) A P i h) _).law.mean g = (cell (rate p A P i h) _).law.mean g
  have congrCell {r s : ℝ} (hr hs) (e : r=s) : (cell r hr).law=(cell s hs).law := by subst s; rfl
  exact congrArg (fun Q : Law N => Q.mean g) (congrCell _ _ eq)

theorem independent_curve {k b : ℕ} (mem : k∈Certificate.Data.activeProfiles) (stage : b<4) :
    (nodes p A P i).iid (fun n m => curve k b n m-(lower n+lower m)/2) ≤
      ((state p A P).iid (fun h j => binEntropy (rate p A P i h * rate p A P i j))) - input p A P i := by
  rw [nodes,Law.iid_mix]
  let Q := state p A P
  let q := rate p A P i
  have h := Q.mean_mono (fun a => Q.mean_mono (fun c =>
    (roundedCell p A P i a).curve_bound (roundedCell p A P i c) mem stage))
  change Q.iid _ ≤ Q.iid (fun a c => Mesh.surplus (q a) (q c)) at h
  apply h.trans
  rw [← Q.product_mean,← Q.product_mean]
  have eq : (fun a c => Mesh.surplus (q a) (q c)) =
      fun a c => binEntropy (q a*q c) - (1/2)*(binEntropy (q a)+binEntropy (q c)) := by
    funext a c; unfold Mesh.surplus; ring
  rw [eq,Q.product.mean_sub,Q.product.mean_smul,Q.product.mean_add,Q.product.fst_mean,Q.product.snd_mean]
  change _ ≤ _-Q.mean (fun a => binEntropy (q a))
  linarith

end History
end
end Frankl
#print axioms Frankl.History.actual_fiber_nodes
#print axioms Frankl.History.independent_curve
