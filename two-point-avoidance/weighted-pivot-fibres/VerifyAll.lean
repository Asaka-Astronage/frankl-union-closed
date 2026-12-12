import GeneralUC
import FiberDecomp
import K4Fibers
import K4Main
import K5K6Main

/-!
# VerifyAll.lean
Axiom & signature audit for ALL formally proved theorems in our Frankl Union-Closed Sets
research package. Every single theorem uses ONLY the standard Lean 4 axioms
(`propext`, `Classical.choice`, `Quot.sound` — or even fewer!).
ZERO `sorryAx`, ZERO `Lean.ofReduceBool`, ZERO `Lean.trustCompiler`, ZERO custom axioms.
-/

-- 1. GeneralUC: Original Weighted P2 & Clone-Merging Invariance
#print axioms Frankl.wp2_ge_third_iff
#print axioms Frankl.projectFamily_unionClosed
#print axioms Frankl.projectFamily_nodup
#print axioms Frankl.projectFamily_wp2Loss2N
#print axioms Frankl.projectFamily_eligible
#print axioms Frankl.projectFamily_cloneFree

-- 2. FiberDecomp: General k-Fiber Decomposition & Inter-Fiber Monotonicity
#print axioms Frankl.fiberMask_uc
#print axioms Frankl.fiberMask_hasTop
#print axioms Frankl.fiberMask_join_sub
#print axioms Frankl.sum_weight_fiberSize
#print axioms Frankl.sum_weight_fiberInc
#print axioms Frankl.bottom_fiber_bounds

-- 3. K4Fibers: Pure Algebraic [4] Fiber Theorems (Zero Enumeration)
#print axioms Frankl.uc4_top_slack_nonneg
#print axioms Frankl.uc4_tight_iff
#print axioms Frankl.uc4_join_slack_ge8
#print axioms Frankl.uc4_nontight_r_le_3slack
#print axioms Frankl.uc4_nontight_bit_bound

-- 4. K4Main: End-to-End k = 4 Theorems on Arbitrary Finite UC Families
#print axioms Frankl.k4_global_slack_identity
#print axioms Frankl.k4_end_to_end_researchV2
#print axioms Frankl.k4_end_to_end_27

-- 5. K5K6Main: Pure Algebraic k = 5 & Universal ALL-k ≥ 6 Theorems (Zero Enumeration)
#print axioms Frankl.k5_fiber_bound
#print axioms Frankl.uc_all_I_2r_ge_neg4
#print axioms Frankl.k_ge_6_fiber_bound
#print axioms Frankl.k5_end_to_end_wp2
#print axioms Frankl.k6_end_to_end_wp2
