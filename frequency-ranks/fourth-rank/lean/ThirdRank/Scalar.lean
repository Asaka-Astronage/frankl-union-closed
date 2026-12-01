import ThirdRank.GridSound

namespace NagelRank.ThirdTable
open Real
set_option maxHeartbeats 0
set_option maxRecDepth 100000

private theorem slopes : ∀ c ∈ certs, 0 ≤ c.slope ∧ c.slope ≤ 17/10 ∧
    c.slope*(1/256)+c.intercept ≤ 0 := by decide +kernel

private theorem g0 : grid certs[0] 0 1 0 1 25 = true := by decide +kernel
private theorem g1 : grid certs[1] 0 1 0 1 25 = true := by decide +kernel
private theorem g2 : grid certs[2] 0 1 0 1 25 = true := by decide +kernel
private theorem g3 : grid certs[3] 0 1 0 1 25 = true := by decide +kernel
private theorem g4 : grid certs[4] 0 1 0 1 25 = true := by decide +kernel
private theorem g5 : grid certs[5] 0 1 0 1 25 = true := by decide +kernel
private theorem g6 : grid certs[6] 0 1 0 1 25 = true := by decide +kernel
private theorem g7 : grid certs[7] 0 1 0 1 25 = true := by decide +kernel
private theorem g8 : grid certs[8] 0 1 0 1 25 = true := by decide +kernel
private theorem g9 : grid certs[9] 0 1 0 1 25 = true := by decide +kernel
private theorem g10 : grid certs[10] 0 1 0 1 25 = true := by decide +kernel
private theorem g11 : grid certs[11] 0 1 0 1 25 = true := by decide +kernel
private theorem g12 : grid certs[12] 0 1 0 1 25 = true := by decide +kernel

private theorem grids : ∀ c ∈ certs, grid c 0 1 0 1 25 = true := by
  unfold certs
  simp only [List.forall_mem_cons,List.not_mem_nil,false_implies,implies_true,and_true]
  exact ⟨g0,g1,g2,g3,g4,g5,g6,g7,g8,g9,g10,g11,g12⟩

theorem slope_nonneg {c : Certificate} (hc : c ∈ certs) : 0 ≤ c.slope := (slopes c hc).1

theorem product {c : Certificate} (hc : c ∈ certs) {x y : ℝ}
    (hx : x ∈ Set.Icc (0:ℝ) 1) (hy : y ∈ Set.Icc (0:ℝ) 1) : ValidAt c x y := by
  apply grid_sound (slopes c hc) (l:=0) (r:=1) (u:=0) (v:=1)
    (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (by norm_num) (grids c hc)
  · simpa using hx.1
  · simpa using hx.2
  · simpa using hy.1
  · simpa using hy.2

end NagelRank.ThirdTable
