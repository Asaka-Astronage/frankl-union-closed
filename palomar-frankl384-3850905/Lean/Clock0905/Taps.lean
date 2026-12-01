module

public import Clock0905.NodeBook

@[expose] public section

namespace Clock0905Private.Taps
end Clock0905Private.Taps
open Clock0905Private.Taps

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data WideVector
noncomputable section
namespace NodeBook
def priced (b : Fin 123) (z : ℤ) (t : IntTable) := atStage b (100000*z) t
def lower {f : Table0905} (b : Fin 123) (k : ℕ) (lo : LowerTable f) := atStage b (k:ℤ) lo.tab
def upper {f : Table0905} (b : Fin 123) (k : ℕ) (hi : UpperTable f) := atStage b (-(k:ℤ)) hi.tab
def previous (s : Fin 122) (f : Fin 122 → NodeBook) : NodeBook :=
  if h : s.val=0 then none else f ⟨s.val-1,by omega⟩

variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
def expectation (b : Fin 123) (f : Table0905) := nodal F G b fun v => (f v:ℝ)
theorem pay_high (b : Fin 122) (f : Table0905) : expectation F G b.castSucc f = gridMarginal F G.high b f := nodal_high .. 
theorem pay_mid (f : Table0905) : expectation F G (Fin.last 122) f = cost (fun T i => nodePay F T i f) G.high G.middle := nodal_middle ..
theorem amount_priced (b : Fin 123) (z : ℤ) (t : IntTable) :
    amount F G (priced b z t) = (z:ℝ)/6144 * expectation F G b (scaled t) := by
  rw [priced,amount_at]
  have eq : (fun v => (scaled t v:ℝ)) = fun v => (1/10^10:ℝ)*t.real v := by
    funext v; simp only [scaled,Rat.cast_div,Rat.cast_pow,Rat.cast_intCast,Rat.cast_ofNat,IntTable.real]; ring
  unfold expectation; rw [eq,Mass.scale]; push_cast; norm_num [nodeDen]; ring

theorem _root_.Clock0905Private.Taps.rounded_exp (b : Fin 123) (t : IntTable) :
    expectation F G b (roundedQ t) = (1/10^15:ℝ)*nodal F G b t.real := by
  unfold expectation; have eq : (fun v => (roundedQ t v:ℝ)) = fun v => (1/10^15:ℝ)*t.real v := by
    funext v; simp only [roundedQ,envelopeScale,Rat.cast_div,Rat.cast_intCast,Int.cast_pow,Int.cast_ofNat,IntTable.real]; ring
  rw [eq,Mass.scale]

theorem amount_lower {f} (b : Fin 123) (k : ℕ) (lo : LowerTable f) :
    amount F G (lower b k lo) ≤ (k:ℝ)/6144 * expectation F G b f := by
  have h : expectation F G b (roundedQ lo.tab) ≤ expectation F G b f :=
    (nodal F G b).mono fun v => (Rat.cast_le (K:=ℝ)).mpr (lo.down v)
  rw [rounded_exp] at h
  rw [lower,amount_at]; push_cast
  have bound := mul_le_mul_of_nonneg_left h (show (0:ℝ) ≤ (k:ℝ)/6144 by positivity)
  norm_num [nodeDen] at ⊢; linarith only [bound]

theorem amount_upper {f} (b : Fin 123) (k : ℕ) (hi : UpperTable f) :
    amount F G (upper b k hi) ≤ -((k:ℝ)/6144) * expectation F G b f := by
  have h : expectation F G b f ≤ expectation F G b (roundedQ hi.tab) :=
    (nodal F G b).mono fun v => (Rat.cast_le (K:=ℝ)).mpr (hi.up v)
  rw [rounded_exp] at h
  rw [upper,amount_at]; push_cast
  have bound := mul_le_mul_of_nonneg_left h (show (0:ℝ) ≤ (k:ℝ)/6144 by positivity)
  norm_num [nodeDen] at ⊢; linarith only [bound]

theorem amount_previous (s : Fin 122) (f : Fin 122 → NodeBook) :
    amount F G (previous s f) = previousStat (fun j => amount F G (f j)) s := by
  unfold previous previousStat; split_ifs <;> simp only [amount_none]

theorem previous_le (s : Fin 122) {f g : Fin 122 → ℝ} (h : ∀ j, f j ≤ g j) :
    previousStat f s ≤ previousStat g s := by unfold previousStat; split_ifs <;> simp [h]

theorem previous_scale (s : Fin 122) (a : ℝ) (f : Fin 122 → ℝ) :
    previousStat (fun j => a*f j) s = a*previousStat f s := by unfold previousStat; split_ifs <;> simp

theorem natWeight (b : Fin 122) : (weightNum b.castSucc:ℝ) = 768*columnWeight length0905 length0905_pos b := by
  simp only [weightNum,Fin.lastCases_castSucc,weight0905,Nat.cast_mul,Nat.cast_ofNat]; ring
end NodeBook
end
end Frankl.Clock0905
