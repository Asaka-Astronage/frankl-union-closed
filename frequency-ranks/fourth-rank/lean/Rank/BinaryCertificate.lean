import Rank.Binary

namespace NagelRank.Binary
open Real
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option exponentiation.threshold 100000
private theorem c0 : Valid (1/1000000) (1/32) := check_sound (n:=32) (by decide +kernel)
private theorem c1 : Valid (1/32) (2/32) := check_sound (n:=32) (by decide +kernel)
private theorem c2 : Valid (2/32) (3/32) := check_sound (n:=32) (by decide +kernel)
private theorem c3 : Valid (3/32) (4/32) := check_sound (n:=32) (by decide +kernel)
private theorem c4 : Valid (4/32) (5/32) := check_sound (n:=32) (by decide +kernel)
private theorem c5 : Valid (5/32) (6/32) := check_sound (n:=32) (by decide +kernel)
private theorem c6 : Valid (6/32) (7/32) := check_sound (n:=32) (by decide +kernel)
private theorem c7 : Valid (7/32) (8/32) := check_sound (n:=32) (by decide +kernel)
private theorem c8 : Valid (8/32) (9/32) := check_sound (n:=32) (by decide +kernel)
private theorem c9 : Valid (9/32) (10/32) := check_sound (n:=32) (by decide +kernel)
private theorem c10 : Valid (10/32) (11/32) := check_sound (n:=32) (by decide +kernel)
private theorem c11 : Valid (11/32) (12/32) := check_sound (n:=32) (by decide +kernel)
private theorem c12 : Valid (12/32) (13/32) := check_sound (n:=32) (by decide +kernel)
private theorem c13 : Valid (13/32) (14/32) := check_sound (n:=32) (by decide +kernel)
private theorem c14 : Valid (14/32) (15/32) := check_sound (n:=32) (by decide +kernel)
private theorem c15 : Valid (15/32) (16/32) := check_sound (n:=32) (by decide +kernel)
private theorem c16 : Valid (16/32) (17/32) := check_sound (n:=32) (by decide +kernel)
private theorem c17 : Valid (17/32) (18/32) := check_sound (n:=32) (by decide +kernel)
private theorem c18 : Valid (18/32) (19/32) := check_sound (n:=32) (by decide +kernel)
private theorem c19 : Valid (19/32) (20/32) := check_sound (n:=32) (by decide +kernel)
private theorem c20 : Valid (20/32) (21/32) := check_sound (n:=32) (by decide +kernel)
private theorem c21 : Valid (21/32) (22/32) := check_sound (n:=32) (by decide +kernel)
private theorem c22 : Valid (22/32) (23/32) := check_sound (n:=32) (by decide +kernel)
private theorem c23 : Valid (23/32) (24/32) := check_sound (n:=32) (by decide +kernel)
private theorem c24 : Valid (24/32) (25/32) := check_sound (n:=32) (by decide +kernel)
private theorem c25 : Valid (25/32) (26/32) := check_sound (n:=32) (by decide +kernel)
private theorem c26 : Valid (26/32) (27/32) := check_sound (n:=32) (by decide +kernel)
private theorem c27 : Valid (27/32) (28/32) := check_sound (n:=32) (by decide +kernel)
private theorem c28 : Valid (28/32) (29/32) := check_sound (n:=32) (by decide +kernel)
private theorem c29 : Valid (29/32) (30/32) := check_sound (n:=32) (by decide +kernel)
private theorem c30 : Valid (30/32) (31/32) := check_sound (n:=32) (by decide +kernel)
private theorem c31 : Valid (31/32) (999999/1000000) := check_sound (n:=32) (by decide +kernel)

private theorem join {l m r : ℚ} (a : Valid l m) (b : Valid m r) : Valid l r := by
  intro x hx hy
  rcases le_total x (m:ℝ) with h | h
  · exact a x hx h
  · exact b x h hy
private theorem central : Valid (1/1000000) (999999/1000000) :=
  join c0 ( join c1 ( join c2 ( join c3 ( join c4 ( join c5 ( join c6 ( join c7 ( join c8 ( join c9 ( join c10 ( join c11 ( join c12 ( join c13 ( join c14 ( join c15 ( join c16 ( join c17 ( join c18 ( join c19 ( join c20 ( join c21 ( join c22 ( join c23 ( join c24 ( join c25 ( join c26 ( join c27 ( join c28 ( join c29 ( join c30 (c31)))))))))))))))))))))))))))))))

theorem diagonal (x : ℝ) (hx : x ∈ Set.Icc (0:ℝ) 1) :
    (c:ℝ)*x*binEntropy x ≤ binEntropy (x^2) := by
  by_cases h : x ≤ 1/1000000
  · exact left hx.1 h
  by_cases k : 999999/1000000 ≤ x
  · exact right k hx.2
  exact central x (by push_cast; linarith) (by push_cast; linarith)

theorem product {x y : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) (hy : y ∈ Set.Icc (0:ℝ) 1) :
    (323/200:ℝ)/2*(y*binEntropy x + x*binEntropy y) ≤ binEntropy (x*y) := by
  apply FranklDiagonal.product_of_diagonal hx hy (by norm_num)
  simpa [c] using diagonal

end NagelRank.Binary
#print axioms NagelRank.Binary.product
