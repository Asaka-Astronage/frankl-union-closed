module

public import ColumnFloor
public import CertData.IndexAll
public import CertData.W0All
public import CertData.W1All
public import CertData.W2All
public import CertData.W3All
public import CertData.Gamma0All
public import CertData.Gamma1All
public import CertData.Gamma2All

@[expose] public section

namespace Frankl.Certificate.Data
open Finset

private theorem all_w (b : Fin 4) : (List.range 141).all (wTest b) = true := by
  fin_cases b
  · exact w0All
  · exact w1All
  · exact w2All
  · exact w3All

private theorem all_gamma (s : Fin 3) : (List.range 23).all (gammaTest s) = true := by
  fin_cases s
  · exact gamma0All
  · exact gamma1All
  · exact gamma2All

theorem column_floor (v : Var) : (-4096:ℚ) ≤ column (value tables) ports (packed rows) v :=
  floor_of_checks all_w all_gamma v

/-- No nonnegative real variables of total mass at most 24 satisfy the actual 1,189 rows. -/
theorem no_model (z : Var → ℝ) (pos : ∀ v, 0 ≤ z v) (total : ∑ v, z v ≤ 24)
    (constraints : ∀ r ∈ rows, Satisfies (value tables) ports z r) : False :=
  impossible _ _ rows sign column_floor (by rw [right]; norm_num) z pos total constraints

end Frankl.Certificate.Data
#print axioms Frankl.Certificate.Data.no_model
