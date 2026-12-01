module

public import Clock0905.ChargeTables

@[expose] public section

namespace Frankl.Clock0905
open Real Mesh
noncomputable section

def meshOK (l r a b : ℕ) : Bool :=
  let d := (r:ℤ)-l
  let m := min ((l:ℤ)*(10^8-l)) ((r:ℤ)*(10^8-r))
  decide (2*d*10^14 ≤ (min (a:ℤ) b)^2 ∨
    (0 < m ∧ d^2*10^22 ≤ 2*m*((a:ℤ)+b)^2))

theorem grid_range (v : Fin 233) : gridX v ∈ Set.Icc (0:ℝ) 1 := by
  have a := grid_strict.monotone (Fin.zero_le v)
  have b := grid_strict.monotone (Fin.le_last v)
  have z : gridX 0 = 0 := by unfold gridX; rw [show grid0905[(0:Fin 233)] = 0 by decide +kernel]; norm_num
  have e : gridX (Fin.last 232) = 1 := by unfold gridX; rw [show grid0905[Fin.last 232] = 10^8 by decide +kernel]; norm_num
  exact ⟨z ▸ a,e ▸ b⟩

theorem meshGap (i : Fin 232) (a b : ℕ)
    (ok : meshOK grid0905[i.castSucc] grid0905[i.succ] a b)
    {t : ℝ} (ht : t ∈ Set.Icc (0:ℝ) 1) :
    gap binEntropy t (gridX i.castSucc) (gridX i.succ) ≤
      mix t (((a:ℝ)/10^11)^2) (((b:ℝ)/10^11)^2) := by
  let l := grid0905[i.castSucc]
  let r := grid0905[i.succ]
  apply profile ht (grid_range _).1 (grid_range _).2 (grid_strict (Fin.castSucc_lt_succ (i:=i))).le
    (by positivity) (by positivity)
  rcases of_decide_eq_true ok with wide|⟨pos,test⟩
  · left
    change 2*((r:ℤ)-l)*10^14 ≤ (min (a:ℤ) b)^2 at wide
    have h := (Int.cast_le (R:=ℝ)).mpr wide
    push_cast at h
    rw [min_div_div_right (by norm_num : (0:ℝ) ≤ 10^11)]
    change 2*((r:ℝ)/100000000-l/100000000) ≤ _
    linarith only [h]
  · right
    let m := min ((l:ℤ)*(10^8-l)) ((r:ℤ)*(10^8-r))
    change 0 < m at pos
    change ((r:ℤ)-l)^2*10^22 ≤ 2*m*((a:ℤ)+b)^2 at test
    have tl := (Int.cast_le (R:=ℝ)).mpr (show m ≤ (l:ℤ)*(10^8-l) from min_le_left ..)
    have tr := (Int.cast_le (R:=ℝ)).mpr (show m ≤ (r:ℤ)*(10^8-r) from min_le_right ..)
    have tx := (Int.cast_le (R:=ℝ)).mpr test
    push_cast at tl tr tx
    refine ⟨(m:ℝ)/10^16, div_pos (Int.cast_pos.mpr pos) (by norm_num),?_,?_,?_⟩
    · change _ ≤ ((l:ℝ)/100000000)*(1-l/100000000)
      linarith only [tl]
    · change _ ≤ ((r:ℝ)/100000000)*(1-r/100000000)
      linarith only [tr]
    · change ((r:ℝ)/100000000-l/100000000)^2 ≤ _
      linarith only [tx]

theorem round_cell (q : ℝ) (hq : q ∈ Set.Icc (0:ℝ) 1) (f : Fin 233 → ℝ) :
    ∃ i : Fin 232, ∃ t ∈ Set.Icc (0:ℝ) 1,
      q = mix t (gridX i.castSucc) (gridX i.succ) ∧ roundEval q hq f = mix t (f i.castSucc) (f i.succ) := by
  unfold roundEval; generalize_proofs h
  let i := h.choose
  let l := gridX i.castSucc
  let r := gridX i.succ
  have edges : l≤q ∧ q≤r := h.choose_spec
  have pos : 0 < r-l := sub_pos.mpr (grid_strict (Fin.castSucc_lt_succ (i:=i)))
  refine ⟨i,(q-l)/(r-l),⟨div_nonneg (sub_nonneg.mpr edges.1) pos.le,
    (div_le_one pos).mpr (sub_le_sub_right edges.2 _)⟩,?_,rfl⟩
  change q = (1-(q-l)/(r-l))*l+(q-l)/(r-l)*r
  field_simp; ring

def meshTable (hi : Fin 233 → ℚ) (a : Fin 233 → ℕ) (v : Fin 233) : ℚ :=
  hi v + ((a v:ℚ)/10^11)^2

theorem meshTable_sound (hi : Fin 233 → ℚ) (a : Fin 233 → ℕ)
    (hH : ∀ i, binEntropy (gridX i) ≤ hi i)
    (ok : ∀ i : Fin 232, meshOK grid0905[i.castSucc] grid0905[i.succ] (a i.castSucc) (a i.succ))
    (q : ℝ) (hq : q ∈ Set.Icc (0:ℝ) 1) :
    binEntropy q ≤ roundEval q hq (fun v => (meshTable hi a v:ℝ)) := by
  obtain ⟨i,t,ht,eq,e⟩ := round_cell q hq (fun v => (meshTable hi a v:ℝ))
  rw [e,eq]
  have g := meshGap i _ _ (ok i) ht
  unfold meshTable; push_cast
  unfold gap mix at *
  linarith only [g,mul_le_mul_of_nonneg_left (hH i.castSucc) (sub_nonneg.mpr ht.2),
    mul_le_mul_of_nonneg_left (hH i.succ) ht.1]

def endNode (v : Fin 233) : ℚ := if v=Fin.last 232 then 1 else 0

theorem endNode_sound (q : ℝ) (hq : q ∈ Set.Icc (0:ℝ) 1) :
    (if q=1 then 1 else 0) ≤ roundEval q hq (fun v => (endNode v:ℝ)) := by
  obtain ⟨i,t,ht,eq,e⟩ := round_cell q hq (fun v => (endNode v:ℝ))
  rw [e]; have lt := grid_strict (Fin.castSucc_lt_succ (i:=i))
  have ne : i.castSucc ≠ Fin.last 232 := by intro h; have := congrArg Fin.val h; simp at this; omega
  simp only [mix,endNode,ite_eq_right ne,Rat.cast_zero,mul_zero,zero_add]
  split_ifs with h k k
  · simp; have hi := (grid_range i.succ).2
    unfold mix at eq
    have tz : t=1 := by
      by_contra tn
      have z := mul_pos (sub_pos.mpr (lt_of_le_of_ne ht.2 tn)) (sub_pos.mpr lt)
      nlinarith only [z,eq,h,hi]
    rw [tz]
  · have lim := grid_strict (lt_of_le_of_ne (Fin.le_last i.succ) k)
    have u := (grid_range (Fin.last 232)).2
    unfold mix at eq
    nlinarith only [mul_nonneg (sub_nonneg.mpr ht.2) (sub_nonneg.mpr lt.le),eq,h,lim,u]
  · simpa using ht.1
  · simp

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.meshTable_sound
