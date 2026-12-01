import ThirdRank.Bounds

namespace NagelRank.ThirdTable
open Real Finset

def Covers (c : Certificate) (m : ℕ) : Prop :=
  c.first ≤ m ∧ ∀ b ∈ c.last, m ≤ b

private def coverCheck : ℕ → List Certificate → Bool
  | _, [] => false
  | lo, c::cs => (lo == c.first) && match c.last with
    | none => true
    | some b => coverCheck (b+1) cs

private theorem coverCheck_sound {lo m : ℕ} {cs : List Certificate}
    (h : coverCheck lo cs) (hm : lo ≤ m) : ∃ c ∈ cs, Covers c m := by
  induction cs generalizing lo with
  | nil => contradiction
  | cons c cs ih =>
    simp only [coverCheck,Bool.and_eq_true,beq_iff_eq] at h
    have first := h.1 ▸ hm
    cases eq : c.last with
    | none => exact ⟨c,List.mem_cons_self,first,by simp [eq]⟩
    | some b =>
      by_cases endAt : m ≤ b
      · exact ⟨c,List.mem_cons_self,first,by simpa [eq] using endAt⟩
      · have rest := h.2
        rw [eq] at rest
        obtain ⟨a,ha,hm⟩ := ih rest (by omega)
        exact ⟨a,List.mem_cons_of_mem _ ha,hm⟩

theorem cover {m : ℕ} (hm : 60 ≤ m) : ∃ c ∈ certs, Covers c m :=
  coverCheck_sound (by decide +kernel : coverCheck 60 certs) hm

def gapBound (c : Certificate) :=
  ((ent (c.r*c.r)).2-c.ell*(ent c.r).1)/(1-c.r*c.r)
def lower (c : Certificate) :=
  if c.A < 1 then (c.A-1)*(logPair 1 (c.last.getD 0)).2
  else (c.A-1)*(logPair 1 c.first).1
def lw (c : Certificate) (i : ℕ) := (logPair 100000 c.weights[i-1]!).1
def scoreBound (c : Certificate) (i : ℕ) :=
  c.A*(logPair 1 i).2 + c.w i / i - c.u*lw c i
def dotQ (c : Certificate) (i j : ℕ) : ℚ := ∑ z : Fin 3, c.g i z*c.g j z

def Checked (c : Certificate) : Prop :=
  0 < c.first ∧ 0 < c.r ∧ c.r < 1 ∧ 0 < c.ell ∧ 0 ≤ c.A ∧ 0 ≤ c.u ∧ c.u ≤ 1 ∧
  (c.A < 1 → c.last.isSome = true) ∧
  (∀ i : Fin 4, 100000 ≤ c.weights[i.val]!) ∧
  ∀ i j k : Fin 4, (i.val+1)*(j.val+1) ≤ 4*(k.val+1) →
    (scoreBound c (i+1:ℕ)+scoreBound c (j+1:ℕ))/2 - 1 -
      (1-c.u)*lw c (k+1:ℕ)+dotQ c (i+1:ℕ) (j+1:ℕ)+gapBound c+1/1000000 ≤ lower c

instance (c : Certificate) : Decidable (Checked c) := by unfold Checked; infer_instance

set_option maxRecDepth 20000 in
set_option maxHeartbeats 0 in
theorem entropyCertificatesChecked : ∀ c ∈ certs, Checked c := by decide +kernel

noncomputable def score (c : Certificate) (i : ℕ) : ℝ :=
  (c.A:ℝ)*log i + (c.w i:ℝ)/i - (c.u:ℝ)*log (c.w i)
noncomputable def gap (c : Certificate) : ℝ :=
  (binEntropy ((c.r:ℝ)*c.r)-(c.ell:ℝ)*binEntropy c.r)/(1-(c.r:ℝ)*c.r)
noncomputable def dotR (c : Certificate) (i j : ℕ) : ℝ := ∑ z : Fin 3, (c.g i z:ℝ)*c.g j z

theorem real_params {c : Certificate} (h : Checked c) :
    0 < (c.r:ℝ) ∧ (c.r:ℝ) < 1 ∧ 0 < (c.ell:ℝ) ∧
    0 ≤ (c.A:ℝ) ∧ 0 ≤ (c.u:ℝ) ∧ (c.u:ℝ) ≤ 1 := by
  obtain ⟨_,r0,r1,e,a,u,v,_⟩ := h
  exact ⟨by exact_mod_cast r0,by exact_mod_cast r1,by exact_mod_cast e,by exact_mod_cast a,by exact_mod_cast u,by exact_mod_cast v⟩

private theorem log_weight {c : Certificate} (h : Checked c) {i : ℕ} (hi : i ∈ Icc 1 4) :
    (lw c i:ℝ) ≤ log (c.w i) ∧ 0 < (c.w i:ℝ) := by
  obtain ⟨_,_,_,_,_,_,_,_,w,_⟩ := h
  obtain ⟨a,b⟩ := mem_Icc.mp hi
  have z := w ⟨i-1,by omega⟩
  change 100000 ≤ c.weights[i-1]! at z
  have l := (logPair_spec z).1
  change _ ≤ log ((c.weights[i-1]!:ℕ)/ (100000:ℝ)) at l
  have eq : ((c.w i):ℝ) = (c.weights[i-1]!:ℕ)/(100000:ℝ) := by simp [Certificate.w,unit]
  rw [eq]
  refine ⟨l,div_pos ?_ (by norm_num)⟩
  exact_mod_cast (show 0 < c.weights[i-1]! by omega)

theorem weight_pos {c : Certificate} (h : Checked c) {i : ℕ} (hi : i ∈ Icc 1 4) :
    0 < (c.w i:ℝ) := (log_weight h hi).2

private theorem score_le {c : Certificate} (h : Checked c) {i : ℕ} (hi : i ∈ Icc 1 4) :
    score c i ≤ (scoreBound c i:ℝ) := by
  obtain ⟨_,_,_,a,u,_⟩ := real_params h
  have z := (logPair_spec (mem_Icc.mp hi).1).2
  simp only [Nat.cast_one,div_one] at z
  unfold score scoreBound
  push_cast
  linarith only [mul_le_mul_of_nonneg_left z a,mul_le_mul_of_nonneg_left (log_weight h hi).1 u]

private theorem gap_le {c : Certificate} (h : Checked c) : gap c ≤ (gapBound c:ℝ) := by
  have ⟨_,r0,r1,e,_⟩ := h
  have hr := (ent_spec r0.le r1.le).1
  have hr2 := (ent_spec (mul_nonneg r0.le r0.le) ((mul_le_mul_of_nonneg_right r1.le r0.le).trans (by simpa using r1.le))).2
  rw [Rat.cast_mul] at hr2
  obtain ⟨s0,s1,ep,_⟩ := real_params h
  unfold gap gapBound
  push_cast
  apply div_le_div_of_nonneg_right _ (by nlinarith [mul_pos s0 (sub_pos.mpr s1)])
  linarith only [hr2,mul_le_mul_of_nonneg_left hr ep.le]

private theorem lower_le {c : Certificate} {m : ℕ} (h : Checked c) (hm : Covers c m) :
    (lower c:ℝ) ≤ ((c.A:ℝ)-1)*log m := by
  have cm := hm.1
  obtain ⟨h0,_,_,_,_,_,_,last,_⟩ := h
  have fm : 0 < (c.first:ℝ) := by exact_mod_cast h0
  have m0 : 0 < (m:ℝ) := by exact_mod_cast h0.trans_le cm
  unfold lower
  split_ifs with e
  · have some := last e
    cases eq : c.last with
    | none => simp [eq] at some
    | some b =>
      have hb := hm.2 b (by simp [eq])
      simp only [Option.getD_some,Rat.cast_mul,Rat.cast_sub,Rat.cast_one]
      have logb := (logPair_spec (a:=1) (b:=b) (by omega)).2
      simp only [Nat.cast_one,div_one] at logb
      have neg : (c.A:ℝ)-1 ≤ 0 := sub_nonpos.mpr (by exact_mod_cast e.le)
      exact mul_le_mul_of_nonpos_left ((log_le_log m0 (by exact_mod_cast hb)).trans logb) neg
  · push_cast
    have logf := (logPair_spec (a:=1) h0).1
    simp only [Nat.cast_one,div_one] at logf
    exact mul_le_mul_of_nonneg_left (logf.trans (log_le_log fm (by exact_mod_cast cm)))
      (sub_nonneg.mpr (by exact_mod_cast le_of_not_gt e))

theorem weighted_pair {c : Certificate} {m i j k : ℕ} (h : Checked c) (hm : Covers c m)
    (hi : i ∈ Icc 1 4) (hj : j ∈ Icc 1 4) (hk : k ∈ Icc 1 4) (prod : i*j ≤ 4*k) :
    (score c i+score c j)/2-1-(1-(c.u:ℝ))*log (c.w k)+dotR c i j +
      gap c + 1/1000000 ≤ ((c.A:ℝ)-1)*log m := by
  have ⟨_,_,_,_,_,_,_,_,_,table⟩ := h
  obtain ⟨i1,i4⟩ := mem_Icc.mp hi
  obtain ⟨j1,j4⟩ := mem_Icc.mp hj
  obtain ⟨k1,k4⟩ := mem_Icc.mp hk
  have z := table ⟨i-1,by omega⟩ ⟨j-1,by omega⟩ ⟨k-1,by omega⟩
  simp only [Nat.sub_add_cancel i1,Nat.sub_add_cancel j1,Nat.sub_add_cancel k1] at z
  have v := (Rat.cast_le (K:=ℝ)).mpr (z prod)
  have dot : ((dotQ c i j):ℝ) = dotR c i j := by simp [dotQ,dotR]
  push_cast at v
  rw [dot] at v
  have wp := mul_le_mul_of_nonneg_left (log_weight h hk).1 (sub_nonneg.mpr (real_params h).2.2.2.2.2)
  linarith only [v,score_le h hi,score_le h hj,wp,gap_le h,lower_le h hm]

end NagelRank.ThirdTable
