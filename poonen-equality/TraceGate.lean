import TraceFibres

namespace TightEquality
open Finset FranklCyclic

variable {X : Type} [Fintype X] [DecidableEq X]

def event (F : Finset (Finset X)) (k : ℕ) (E : Finset (Finset X)) (blank : Bool) :
    Finset (Ticket F k) := univ.filter fun i =>
  (match i with
   | none => blank
   | some l => decide (l.2.val ∈ E)) = true

private theorem event_card (F : Finset (Finset X)) (k : ℕ) (E : Finset (Finset X))
    (hE : E ⊆ F) (flag : Bool) :
    (event F k E flag).card = k*E.card + (if flag then 1 else 0) := by
  classical
  rw [event,card_filter,Fintype.sum_option,Fintype.sum_prod_type]
  have ev : (∑ r : ↥F, if r.val ∈ E then 1 else 0) = E.card := by
    rw [← F.sum_subtype (by simp) (fun r : Finset X => if r ∈ E then (1:ℕ) else 0),
      sum_boole]
    apply congrArg Finset.card
    ext r
    exact mem_filter.trans (and_iff_right_of_imp (@hE r))
  change (if flag=true then 1 else 0) +
      (∑ _ : Fin k, ∑ r : ↥F, if decide (r.val ∈ E)=true then 1 else 0) = _
  simp only [decide_eq_true_eq,ev,sum_const,card_univ,Fintype.card_fin,nsmul_eq_mul]
  cases flag <;> simp [add_comm]

private theorem choose_repeat {J : Type} [Fintype J] (s ell : ℕ) (m : J → ℕ)
    (base gain : ℝ) (hg : 0 < gain) (hgap : (∑ j : J, (m j)^2) < s*ell) :
    ∃ k : ℕ, 0 < k ∧
      (∑ j : J, (((k:ℝ)*m j+1)^2-((k:ℝ)*m j+1))) * gain +
        ((k:ℝ)*s)*base < ((k:ℝ)*s)*((k:ℝ)*ell)*gain := by
  let d : ℝ := (s:ℝ)*ell - ∑ j : J, (m j : ℝ)^2
  have dd : 0 < d := by
    dsimp [d]; apply sub_pos.mpr; exact_mod_cast hgap
  obtain ⟨r,hr⟩ := exists_nat_gt (((∑ j : J, (m j : ℝ))*gain+(s:ℝ)*base)/(d*gain))
  let k := r+1
  have hk : 0 < k := Nat.succ_pos _
  have hh : ((∑ j : J, (m j : ℝ))*gain+(s:ℝ)*base) < (k:ℝ)*(d*gain) := by
    apply (div_lt_iff₀ (mul_pos dd hg)).mp
    exact hr.trans (by dsimp [k]; push_cast; linarith)
  refine ⟨k,hk,?_⟩
  have expand : (∑ j : J, (((k:ℝ)*m j+1)^2-((k:ℝ)*m j+1))) =
      (k:ℝ)^2*(∑ j : J,(m j:ℝ)^2) + k*(∑ j : J,(m j:ℝ)) := by
    rw [mul_sum,mul_sum,← sum_add_distrib]
    exact sum_congr rfl fun _ _ => by ring
  rw [expand]
  have pos : (0:ℝ) < k := by exact_mod_cast hk
  dsimp [d] at hh
  nlinarith only [mul_lt_mul_of_pos_left hh pos]

def largeRows (F : Finset (Finset X)) (V : Finset X) (b : ℕ) :=
  F.filter fun R => (cell F V (R ∩ V)).card = b

def absent (F : Finset (Finset X)) (x : X) := F.filter fun R => x ∉ R

/-- A general two-size trace certificate for a genuine counterexample. -/
theorem trace_gate (F : Finset (Finset X)) (V : Finset X)
    (hc : Closed F) (h0 : ∅ ∈ F) (tight : ∀ x, 2*freq F x ≤ F.card)
    (a b : ℕ) (ha : 0 < a) (hab : a < b)
    (sizes : ∀ R ∈ F, (cell F V (R ∩ V)).card = a ∨ (cell F V (R ∩ V)).card = b)
    (fullSmall : (cell F V V).card ≠ b)
    (gap : (∑ x ∈ V, (absent F x).card^2) < F.card*(largeRows F V b).card) :
    Counterexample := by
  classical
  let base := Real.log a
  let gain := Real.log b - base
  have hg : 0 < gain := sub_pos.mpr (Real.log_lt_log (by exact_mod_cast ha) (by exact_mod_cast hab))
  let m := fun j : ↥V => (absent F j.val).card
  have gap' : (∑ j : ↥V, (m j)^2) < F.card*(largeRows F V b).card := by
    rwa [← V.sum_subtype (by simp) (fun x => (absent F x).card^2)]
  obtain ⟨k,hk,hscore⟩ := choose_repeat F.card (largeRows F V b).card m base gain hg gap'
  let I := Ticket F k
  let A : Finset I → Finset (Finset X) := schedule V
  let Big := event F k (largeRows F V b) false
  let Blank : Finset I := {none}
  let M := fun j : ↥V => event F k (absent F j.val) true
  have szI : Fintype.card I = k*F.card+1 := by simp [I,Ticket]
  have szBig : Big.card = k*(largeRows F V b).card := by
    simpa [Big] using event_card F k (largeRows F V b) (filter_subset ..) false
  have szM (j : ↥V) : (M j).card = k*m j + 1 := by
    simpa [M,m] using event_card F k (absent F j.val) (filter_subset ..) true
  let other : I := some (⟨0,hk⟩,⟨∅,h0⟩)
  apply two_size_gate A none other (by simp [other]) Big Blank M base gain
    (fun S _ => schedule_pos hc h0 _ S)
    (fun S T _ _ _ hu _ hv => schedule_join h0 hc V S T hu hv) _ _ _
    (schedule_rate V k tight)
  · intro i
    cases i with
    | none =>
      change Real.log (schedule (F:=F) (k:=k) V {none}).card = _
      rw [schedule_blank]
      simp [Big,Blank,event]
    | some l =>
      change Real.log (schedule (F:=F) (k:=k) V {some l}).card = _
      rw [schedule_atom]
      obtain h | h := sizes l.2.val l.2.property
      · simp [Big,Blank,event,largeRows,h,hab.ne,base]
      · simp [Big,Blank,event,largeRows,h,gain]
  · intro S i hi j hj hij
    have hnot : ¬ S ⊆ {none} := fun he => hij
      ((mem_singleton.mp (he hi)).trans (mem_singleton.mp (he hj)).symm)
    have hr := joined_mem hc h0 S
    have val : A S = cell F V (joined S ∩ V) := by simp [A,schedule,hnot]
    rw [val]
    have nonneg : 0 ≤ (∑ u : ↥V, if i ∈ M u ∧ j ∈ M u then (1:ℝ) else 0) := by positivity
    rcases sizes _ hr with h | h
    · rw [h]
      dsimp [base] at *
      linarith [mul_nonneg hg.le nonneg]
    · have different : joined S ∩ V ≠ V := fun eq => fullSmall (by rwa [eq] at h)
      obtain ⟨x,hx,hA⟩ : ∃ x ∈ V, x ∉ joined S := by
        by_contra! hn
        exact different (inter_eq_right.mpr hn)
      let u : ↥V := ⟨x,hx⟩
      have missing (t : I) (ht : t ∈ S) : t ∈ M u := by
        have hh : x ∉ printed t := fun hxt => hA (mem_biUnion.mpr ⟨_,ht,hxt⟩)
        cases t with
        | none => simp [M,event]
        | some l => simpa [M,event,absent,u,printed] using hh
      have ge := single_le_sum (s:=univ)
        (f:=fun v : ↥V => if i ∈ M v ∧ j ∈ M v then (1:ℝ) else 0)
        (fun _ _ => by positivity) (mem_univ u)
      simp only [ite_eq_left (And.intro (missing i hi) (missing j hj))] at ge
      rw [h]
      dsimp [gain] at *
      linarith [mul_le_mul_of_nonneg_left ge hg.le]
  · simp only [szI,szBig,szM,Blank,card_singleton,Nat.cast_add,Nat.cast_mul,
      Nat.cast_one,add_sub_cancel_right,mul_one]
    exact hscore

end TightEquality
