module

public import KernelStrategy
public import MixLaw

@[expose] public section

namespace Frankl.History
open Finset Real Grid GridRounding Certificate.Data
noncomputable section

def maximum {X : Type*} (f : X → ℝ) : List X → ℝ
  | [] => 0
  | i::is => max (f i) (maximum f is)

theorem maximum_nonneg {X : Type*} (f : X → ℝ) (xs : List X) : 0≤maximum f xs := by
  induction xs with
  | nil => rfl
  | cons i xs ih => exact ih.trans (le_max_right ..)

theorem le_maximum {X : Type*} {f : X → ℝ} {xs : List X} {x : X} (mem : x∈xs) :
    f x≤maximum f xs := by
  induction xs with
  | nil => simp at mem
  | cons i xs ih =>
    rcases List.mem_cons.mp mem with rfl | h
    · exact le_max_left ..
    · exact (ih h).trans (le_max_right ..)

theorem maximum_le {X : Type*} {f : X → ℝ} {xs : List X} {u : ℝ}
    (pos : 0≤u) (bounds : ∀ i∈xs, f i≤u) : maximum f xs≤u := by
  induction xs with
  | nil => exact pos
  | cons i xs ih => exact max_le (bounds i (List.mem_cons_self ..)) (ih (fun a ha => bounds a (List.mem_cons_of_mem _ ha)))

def bestFinite (Q : Law N) := maximum (fun k => Q.iid (finiteForm k)) finiteIds
def phaseSquare (Q : Law N) (k : ℕ) := (Q.mean (fun n : N => (fQ (phaseNode k n):ℝ)))^2
def bestTail (Q : Law N) := max (bestFinite Q) (maximum (phaseSquare Q) phaseIds)

theorem bestFinite_nonneg (Q : Law N) : 0≤bestFinite Q := maximum_nonneg .. 
theorem bestTail_nonneg (Q : Law N) : 0≤bestTail Q := (bestFinite_nonneg Q).trans (le_max_left ..)

theorem finite_cap (Q : Law N) (k : ℕ) (hk : k∈finiteIds) : Q.iid (finiteForm k) ≤ log 2 := by
  obtain ⟨M⟩ := finiteRegistered hk
  have all (i j : N) : finiteForm k i j ≤ log 2 := by
    have h := M.point_spectral M.phase_eq i j
    have pos : 0≤distanceHalf (Model.w (node:=fun n => finiteNode k n)) i j :=
      sum_nonneg fun _ _ => div_nonneg (sq_nonneg _) (by norm_num)
    rw [finiteForm,M.real_finite i j]
    linarith only [h,pos,binEntropy_le_log_two (p:=x i*x j+Coupling.dot M.u i j)]
  have h := Q.mean_mono (fun i => Q.mean_mono (all i))
  simpa only [Law.mean_const,Law.iid] using h

theorem phase_cap (Q : Law N) (k : ℕ) (hk : k∈phaseIds) : phaseSquare Q k ≤ log 2 := by
  obtain ⟨M⟩ := phaseRegistered hk
  let f := fun n : N => (fQ (phaseNode k n):ℝ)
  have h := Q.mean_mono (fun i => Q.mean_mono (fun j => (M.point_phase M.phase_eq i j).trans binEntropy_le_log_two))
  change Q.iid (fun i j => f i*f j) ≤ _ at h
  rw [Law.iid_mul] at h
  simpa only [phaseSquare,pow_two,f,Law.mean_const] using h

theorem bestFinite_cap (Q : Law N) : bestFinite Q ≤ log 2 :=
  maximum_le (log_nonneg (by norm_num)) (finite_cap Q)
theorem bestTail_cap (Q : Law N) : bestTail Q ≤ log 2 :=
  max_le (bestFinite_cap Q) (maximum_le (log_nonneg (by norm_num)) (phase_cap Q))

theorem affine_phase_le (Q : Law N) {k : ℕ} (hk : k∈phaseIds) (t : ℚ) :
    Q.mean (phaseForm k t) ≤ bestTail Q := by
  apply le_trans _ ((le_maximum (f:=phaseSquare Q) hk).trans (le_max_right ..))
  let f := fun n : N => (fQ (phaseNode k n):ℝ)
  have eq : phaseForm k t = fun n => (2*(t:ℝ))*f n-(t:ℝ)^2 := by
    funext n
    change ((2*t*fQ (phaseNode k n)-t^2:ℚ):ℝ)=_; push_cast; rfl
  rw [eq,Law.mean_sub,Law.mean_smul,Law.mean_const]
  change _ ≤ (Q.mean f)^2
  nlinarith only [sq_nonneg (Q.mean f-(t:ℝ))]

theorem affine_finite_le (Q : Law N) {j : ℕ} (hk : (tanInfo j).1∈finiteIds) (len : (tanInfo j).2.length≤dim) :
    Q.mean (tanForm j) ≤ bestTail Q :=
  (tangent_lower hk len _).trans ((le_maximum (f:=fun t => Q.iid (finiteForm t)) hk).trans (le_max_left (bestFinite Q) _))

theorem finite_convex {ι : Type*} [Fintype ι] (μ : Law ι) (P : ι → Law N) {k : ℕ} (hk : k∈finiteIds) :
    (μ.mix P).iid (finiteForm k) ≤ μ.mean (fun z => (P z).iid (finiteForm k)) := by
  obtain ⟨M⟩ := finiteRegistered hk
  let c := Model.c (node:=fun n => finiteNode k n)
  let v := Model.v (node:=fun n => finiteNode k n)
  have e (Q : Law N) : Q.iid (finiteForm k)=2*Q.mean c-∑ l, Q.variance (fun n => v n l) := by
    have eq : finiteForm k=kernelFloor c v := funext fun n => funext (fun m => M.real_finite n m)
    rw [eq,← Q.product_mean,Q.product.mean_kernel,Q.product_mean,Coupling.independent_distance]
  simp only [e,Law.mean_sub,Law.mean_smul,Law.mean_sum,Law.mix_mean]
  exact sub_le_sub_left (sum_le_sum fun l _ => μ.mean_mix_variance P (fun n => v n l)) _

theorem best_convex {ι : Type*} [Fintype ι] (μ : Law ι) (P : ι → Law N) :
    bestFinite (μ.mix P) ≤ μ.mean (fun z => bestFinite (P z)) := by
  apply maximum_le (μ.mean_nonneg fun _ => bestFinite_nonneg _)
  intro k hk
  exact (finite_convex μ P hk).trans (μ.mean_mono fun z => le_maximum (f:=fun t => (P z).iid (finiteForm t)) hk)

variable {α Ω : Type*} [Fintype α] [DecidableEq α] [Fintype Ω]
variable (p : Law Ω) (A : Ω → Finset α) (P : Finset α) (i : α)

theorem maximum_advances {X : Type*} {rho : ℝ} (hn : 0≤rho) (fresh : i∉P)
    (f : X → ℝ) (xs : List X) (ok : ∀ a∈xs, Advances p A rho P i (f a)) :
    Advances p A rho P i (maximum f xs) := by
  induction xs with
  | nil => exact zero_advances p A P i fresh hn
  | cons a xs ih => exact advances_max p A (ok a (List.mem_cons_self ..)) (ih fun b hb => ok b (List.mem_cons_of_mem _ hb))

theorem finite_best_step (fresh : i∉P) : Advances p A 1 P i (bestFinite (nodes p A P i)) :=
  maximum_advances p A P i (by norm_num) fresh _ finiteIds (fun _ h => finite_advances p A P i fresh h)

theorem tail_best_step (fresh : i∉P) : Advances p A 1 P i (bestTail (nodes p A P i)) := by
  apply advances_max p A (finite_best_step p A P i fresh)
  apply maximum_advances p A P i (by norm_num) fresh
  intro k hk
  obtain ⟨M⟩ := phaseRegistered hk
  apply bank_advances p A P i M.toModel fresh (rho:=1) (by rw [M.rho_eq]; norm_num)
  intro J ctrl
  let Q := nodes p A P i
  let f := Model.f (node:=fun n => phaseNode k n)
  have low := ctrl.lower f
  have lo := J.mean_mono (M.point_phase M.phase_eq)
  change J.cross f f ≤ _ at lo
  change 0 ≤ J.cross f f - Q.mean f*Q.mean f at low
  change (Q.mean f)^2 ≤ _
  linarith only [low,lo]

end
end Frankl.History
#print axioms Frankl.History.best_convex
#print axioms Frankl.History.tail_best_step
