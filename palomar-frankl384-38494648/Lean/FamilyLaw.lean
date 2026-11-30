module

public import History
public import Spectral

@[expose] public section

namespace Frankl
open Finset Real
noncomputable section
namespace Law
variable {Ω K : Type*} [Fintype Ω] [Fintype K]

theorem map_id (p : Law Ω) [DecidableEq Ω] : p.map id=p := by
  apply eq_of_mean; intro g
  rw [map_mean]; rfl

theorem map_entropy_injective (p : Law Ω) [DecidableEq K] (f : Ω → K) (inj : Function.Injective f) :
    (p.map f).entropy = p.entropy := by
  classical
  have ne : Nonempty Ω := by
    by_contra! h
    have total := p.total
    simp at total
  obtain ⟨g,hg⟩ := inj.hasLeftInverse
  have back : (p.map f).map g=p := by
    rw [map_comp,show g ∘ f=id from funext hg,map_id]
  have h := (p.map f).entropy_map_le g
  rw [back] at h
  exact le_antisymm (p.entropy_map_le _) h

end Law
namespace History
variable {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
variable (p : Law Ω) (A : Ω → Finset α)

omit [Fintype Ω] in
theorem obs_univ : obs A univ=A := by funext a; simp [obs,trace]
omit [Fintype α] [Fintype Ω] in
theorem obs_empty : obs A ∅=fun _ => ∅ := by funext a; simp [obs,trace]

theorem terminal_bound {F : Finset (Finset α)} (nonempty : F.Nonempty) (closed : Closed F)
    (inF : ∀ w, A w ∈ F) (J : Coupling (state p A univ)) :
    unionEntropy p A J ≤ log F.card := by
  apply Law.entropy_le_log_card _ F nonempty
  intro U no
  by_contra ne
  have pos := lt_of_le_of_ne ((J.law.map (fun s => s.1 ∪ s.2)).nonneg U) (Ne.symm ne)
  obtain ⟨s,h,e⟩ := J.law.exists_map_pos (fun s => s.1 ∪ s.2) U pos
  have member (h : Finset α) (pos : 0 < (state p A univ).mass h) : h∈F := by
    obtain ⟨w,_,hw⟩ := p.exists_map_pos (obs A univ) h pos
    rw [obs_univ] at hw
    rw [← hw]; apply inF
  exact no (e ▸ closed _ (member _ (h.trans_le (J.mass_le_fst ..))) _
    (member _ (h.trans_le (J.mass_le_snd ..))))

/-- A one-step guarantee against every admissible law of both histories. The chosen
transition is allowed to depend on that law. -/
def Advances (rho : ℝ) (P : Finset α) (i : α) (c : ℝ) : Prop :=
  ∀ J : Coupling (state p A P), J.Control rho →
    ∃ J' : Coupling (state p A (insert i P)), J'.Control rho ∧
      unionEntropy p A J+c ≤ unionEntropy p A J'

theorem advances_mono {rho c d : ℝ} {P : Finset α} {i : α}
    (ok : Advances p A rho P i c) (le : d≤c) : Advances p A rho P i d := by
  intro J h
  obtain ⟨J',ctrl,gain⟩ := ok J h
  exact ⟨J',ctrl,by linarith only [le,gain]⟩

theorem advances_max {rho c d : ℝ} {P : Finset α} {i : α}
    (left : Advances p A rho P i c) (right : Advances p A rho P i d) :
    Advances p A rho P i (max c d) := by
  rcases le_total c d with h | h
  · rwa [max_eq_right h]
  · rwa [max_eq_left h]

/-- The feature bank can be selected after seeing the current joint distribution. -/
theorem advances_kernel {rho c : ℝ} {P : Finset α} {i : α} (fresh : i∉P) (hn : 0≤rho)
    (choose : ∀ (J : Coupling (state p A P)), J.Control rho →
      ∃ n : ℕ, ∃ u : Finset α → Fin n → ℝ, Coupling.Allowed (rate p A P i) u ∧
      (∀ a, Coupling.dot u a a ≤ rho*rate p A P i a*(1-rate p A P i a)) ∧
      c ≤ J.mean (fun a b => binEntropy (rate p A P i a*rate p A P i b+Coupling.dot u a b))) :
    Advances p A rho P i c := by
  intro J ctrl
  obtain ⟨_,u,ok,norm,out⟩ := choose J ctrl
  refine ⟨next p A J i u ok,next_control p A J ctrl hn i u ok norm,?_⟩
  have h := next_gain p A J i fresh u ok
  linarith only [out,h]

end History

namespace FamilyLaw
variable {α : Type*} [Fintype α] [DecidableEq α] (F : Finset (Finset α)) [Nonempty ↥F]

abbrev p := Law.uniform ↥F
abbrev member (a : ↥F) : Finset α := a.val

theorem full_entropy : (History.state (p F) (member F) univ).entropy = log F.card := by
  rw [History.state,History.obs_univ,Law.map_entropy_injective _ _ Subtype.val_injective,Law.entropy_uniform]
  simp

omit [Fintype α] in
theorem occurrence (i : α) :
    (p F).mean (fun a => if i ∈ (a:Finset α) then 1 else 0) =
    ((F.filter (fun a => i∈a)).card:ℝ)/F.card := by
  classical
  change (∑ a : ↥F, (1 / (Fintype.card ↥F : ℝ)) * (if i∈(a:Finset α) then 1 else 0)) = _
  rw [← mul_sum,Fintype.card_coe]
  have eq : (∑ a : ↥F, (if i∈(a:Finset α) then (1:ℝ) else 0)) = _ := F.sum_attach (fun a => if i∈a then (1:ℝ) else 0)
  rw [eq]
  simp [Finset.sum_boole,div_eq_inv_mul]

theorem mean_absent {i : α} (failure : ¬Frequent (38494648/100000000) F i) :
    (61505352/100000000:ℝ) ≤ (p F).mean (Law.indicator ∘ History.bit (member F) i) := by
  have eq : Law.indicator ∘ History.bit (member F) i =
      fun a : ↥F => 1 - (if i ∈ (a:Finset α) then (1:ℝ) else 0) := by
    funext a; by_cases h : i∈(a:Finset α) <;> simp [Function.comp_def,Law.indicator,History.bit,History.absent,member,h]
  rw [eq,Law.mean_sub,Law.mean_const,occurrence]
  have pos : (0:ℝ) < F.card := by exact_mod_cast F.card_pos.mpr (by obtain ⟨a⟩ := ‹Nonempty ↥F›; exact ⟨a,a.property⟩)
  have hs : ((F.filter (fun a => i∈a)).card:ℝ) ≤ (38494648/100000000:ℝ)*F.card := by
    have hq := (Rat.cast_le (K:=ℝ)).mpr (le_of_not_gt failure)
    simpa only [Rat.cast_natCast,Rat.cast_mul,Rat.cast_div,Rat.cast_ofNat] using hq
  linarith only [(div_le_iff₀ pos).mpr hs]

theorem stage_mean (P : Finset α) (i : α) :
    (History.state (p F) (member F) P).mean (History.rate (p F) (member F) P i) =
      (p F).mean (Law.indicator ∘ History.bit (member F) i) := Law.tower .. 

end FamilyLaw
end
end Frankl
#print axioms Frankl.FamilyLaw.mean_absent
#print axioms Frankl.History.advances_kernel
