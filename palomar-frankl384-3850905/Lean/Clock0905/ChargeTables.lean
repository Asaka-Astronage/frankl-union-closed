module

public import Clock0905.WeightedCharge
public import Clock0905.LiftGrid
public import MeshError

@[expose] public section

namespace Clock0905Private.ChargeTables
end Clock0905Private.ChargeTables
open Clock0905Private.ChargeTables

namespace Frankl.Clock0905
open Finset Real History
noncomputable section

abbrev precision : ℕ := 2^204
abbrev fitScale : ℕ := 10^12

/-- Source logarithm numerators have binary denominator 2^150. The independent
kernel check uses a narrower enclosure so the original endpoints can be retained. -/
structure CapLogs where
  bias : ℕ
  plusLo : ℤ
  plusHi : ℤ
  minusLo : ℤ

def CapLogs.B (c : CapLogs) : ℚ := c.bias/(fitScale:ℚ)
def binary (z : ℤ) : ℚ := z/(2^150:ℚ)

def CapLogs.ok (c : CapLogs) : Bool :=
  let lohi := LogBounds.negLog precision 75 fitScale (fitScale+c.bias)
  let minus := LogBounds.negLog precision 75 (fitScale-c.bias) fitScale
  decide (c.bias < fitScale ∧ c.plusLo * 2^54 ≤ (lohi.1:ℤ) ∧
    (lohi.2:ℤ) ≤ c.plusHi * 2^54 ∧ (minus.2:ℤ) ≤ -c.minusLo * 2^54)

theorem CapLogs.sound {c : CapLogs} (h : c.ok) :
    ((c.B:ℝ) ∈ Set.Ico (0:ℝ) 1) ∧
    ((binary c.plusLo:ℝ) ≤ log (1+c.B) ∧ log (1+c.B) ≤ (binary c.plusHi:ℝ)) ∧
      (binary c.minusLo:ℝ) ≤ log (1-c.B) := by
  obtain ⟨small,lo,hi,minus⟩ := of_decide_eq_true h
  have h₁ := LogBounds.negLog_spec precision 75 fitScale (fitScale+c.bias) (by omega)
  have h₂ := (LogBounds.negLog_spec precision 75 (fitScale-c.bias) fitScale (by omega)).2
  let B : ℝ := c.bias/(fitScale:ℝ)
  have BB : (c.B:ℝ) = B := by simp [CapLogs.B,B]
  have lt : (c.bias:ℝ) < fitScale := by exact_mod_cast small
  have bounds : B ∈ Set.Ico (0:ℝ) 1 := ⟨by dsimp [B]; positivity,
    (div_lt_one (by norm_num)).mpr lt⟩
  have ep : ((fitScale+c.bias:ℕ):ℝ)/fitScale = 1+B := by dsimp [B]; push_cast; ring
  have em : (fitScale:ℝ)/((fitScale-c.bias:ℕ):ℝ) = (1-B)⁻¹ := by
    rw [Nat.cast_sub small.le]; dsimp [B]; field_simp
  rw [ep] at h₁
  rw [em,log_inv] at h₂
  rw [BB]
  refine ⟨bounds,?_,?_⟩
  · have a := (Int.cast_le (R:=ℝ)).mpr lo
    have b := (Int.cast_le (R:=ℝ)).mpr hi
    push_cast at a b
    norm_num [binary,precision] at h₁ a b ⊢
    constructor <;> linarith only [a,b,h₁.1,h₁.2]
  · have a := (Int.cast_le (R:=ℝ)).mpr minus
    push_cast at a
    norm_num [binary,precision] at h₂ a ⊢
    linarith only [a,h₂]

/-- H is the upper endpoint from the original entropy checker. -/
def entropyOK (x : ℕ) (H : ℚ) : Bool :=
  decide (x ≤ 10^8 ∧ ((LogBounds.entropy precision 75 x (10^8)).2:ℚ)/precision ≤ H)

theorem entropyOK_sound {x : ℕ} {H : ℚ} (h : entropyOK x H) :
    binEntropy ((x:ℝ)/10^8) ≤ (H:ℝ) := by
  obtain ⟨hx,test⟩ := of_decide_eq_true h
  have bound := (LogBounds.entropy_spec precision 75 x (10^8) (by decide) hx).2
  have t := (Rat.cast_le (K:=ℝ)).mpr test
  push_cast at t bound
  norm_num [precision] at t bound
  linarith only [t,bound]

def rawPhi (c : CapLogs) (x hi ln2lo : ℚ) : ℚ :=
  if 2*x ≤ 1 then 0 else if 2*x ≤ 1+c.B then ln2lo-hi
  else binary c.plusLo*x + binary c.minusLo*(1-x)

theorem rawPhi_le {c : CapLogs} (ok : c.ok) {x H l : ℚ} (hx : (x:ℝ) ∈ Set.Icc (0:ℝ) 1)
    (hH : binEntropy (x:ℝ) ≤ H) (hl : (l:ℝ) ≤ log 2) :
    ((rawPhi c x H l:ℚ):ℝ) ≤ phi c.B x := by
  obtain ⟨hB,⟨lo,_⟩,minus⟩ := c.sound ok
  unfold rawPhi
  split_ifs with left mid
  · have hx2 : 2*(x:ℝ) ≤ 1 := by exact_mod_cast left
    rw [phi_lower_branch hB.1 (by linarith)]
    simp
  · have hx2 : 1 < 2*(x:ℝ) := by exact_mod_cast lt_of_not_ge left
    have hx3 : 2*(x:ℝ) ≤ 1+(c.B:ℝ) := by exact_mod_cast mid
    rw [phi_middle_branch hB.2 (by linarith) (by linarith)]
    push_cast; linarith only [hH,hl]
  · have hx2 : 1+(c.B:ℝ) < 2*(x:ℝ) := by exact_mod_cast lt_of_not_ge mid
    rw [phi_upper_branch (by linarith)]
    unfold gainAt
    push_cast
    linarith only [mul_le_mul_of_nonneg_right lo hx.1,
      mul_le_mul_of_nonneg_right minus (sub_nonneg.mpr hx.2)]

def debitQ (B l r : ℚ) :=
  if l < (1+B)/2 ∧ 1/2 < r then (r-l)^2/(2*(1-B^2)) else 0

theorem _root_.Clock0905Private.ChargeTables.cast_debit (B l r : ℚ) :
    (debitQ B l r:ℝ) = cellDebit B l r := by
  unfold debitQ cellDebit
  have e : (l < (1+B)/2 ∧ 1/2 < r) ↔ ((l:ℝ) < (1+(B:ℝ))/2 ∧ 1/2 < (r:ℝ)) := by
    rw [← Rat.cast_lt (K:=ℝ) (p:=l) (q:=(1+B)/2), ← Rat.cast_lt (K:=ℝ) (q:=r) (p:=1/2)]
    push_cast; rfl
  by_cases h : l < (1+B)/2 ∧ 1/2 < r
  · rw [ite_eq_left h,ite_eq_left (e.mp h)]; push_cast; rfl
  · rw [ite_eq_right h,ite_eq_right ((not_congr e).mp h)]; simp

def gainTable (c : CapLogs) (hi : Fin 233 → ℚ) (ln2lo : ℚ) (v : Fin 233) : ℚ :=
  let x := gridQ v
  let left := gridQ ⟨v.val-1,by omega⟩
  let right := gridQ ⟨min (v.val+1) 232,by omega⟩
  rawPhi c x (hi v) ln2lo - max (debitQ c.B left x) (debitQ c.B x right)

theorem gainTable_sound {c : CapLogs} (ok : c.ok) (hi : Fin 233 → ℚ)
    (hH : ∀ i, binEntropy (gridX i) ≤ hi i) {l : ℚ} (hl : (l:ℝ) ≤ log 2)
    (q : ℝ) (hq : q ∈ Set.Icc (0:ℝ) 1) :
    roundEval q hq (fun v => (gainTable c hi l v:ℝ)) ≤ phi c.B q := by
  apply cap_round_table _ _ (c.sound ok).1 hq
  intro i
  have node (v : Fin 233) : (rawPhi c (gridQ v) (hi v) l:ℝ) ≤ phi c.B (gridX v) := by
    have u : gridX v ∈ Set.Icc (0:ℝ) 1 := by
      have a := grid_strict.monotone (Fin.zero_le v)
      have b := grid_strict.monotone (Fin.le_last v)
      have z : gridX 0 = 0 := by unfold gridX; rw [show grid0905[(0:Fin 233)] = 0 by decide +kernel]; norm_num
      have e : gridX (Fin.last 232) = 1 := by unfold gridX; rw [show grid0905[Fin.last 232] = 10^8 by decide +kernel]; norm_num
      exact ⟨z ▸ a,e ▸ b⟩
    rw [← gridQ_cast] at u ⊢
    exact rawPhi_le ok u (by simpa [gridQ_cast] using hH v) hl
  have next : (⟨min (i.castSucc.val+1) 232,by omega⟩ : Fin 233) = i.succ := by ext; simp
  have prev : (⟨i.succ.val-1,by omega⟩ : Fin 233) = i.castSucc := by ext; simp
  simp only [gainTable,Rat.cast_sub,Rat.cast_max,next,prev,cast_debit,gridQ_cast]
  exact ⟨sub_le_sub (node _) (le_max_right ..), sub_le_sub (node _) (le_max_left ..)⟩

end
end Frankl.Clock0905
#print axioms Frankl.Clock0905.gainTable_sound
