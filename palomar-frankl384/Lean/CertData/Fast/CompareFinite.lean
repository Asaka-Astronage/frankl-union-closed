module

public import CertData.Fast.Checks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

private theorem finitePassBlock000 : ([0] : List ℕ).all (finiteRowOK) = true := by decide +kernel
private theorem finitePassBlock001 : ([1] : List ℕ).all (finiteRowOK) = true := by decide +kernel
private theorem finitePassBlock002 : ([2] : List ℕ).all (finiteRowOK) = true := by decide +kernel
private theorem finitePassBlock003 : ([3] : List ℕ).all (finiteRowOK) = true := by decide +kernel
private theorem finitePassBlock004 : ([4] : List ℕ).all (finiteRowOK) = true := by decide +kernel
private theorem finitePassBlock005 : ([5] : List ℕ).all (finiteRowOK) = true := by decide +kernel
private theorem finitePassBlock006 : ([6] : List ℕ).all (finiteRowOK) = true := by decide +kernel
private theorem finitePassBlock007 : ([7] : List ℕ).all (finiteRowOK) = true := by decide +kernel
private theorem finitePassBlock008 : ([8] : List ℕ).all (finiteRowOK) = true := by decide +kernel
private theorem finitePassBlock009 : ([9] : List ℕ).all (finiteRowOK) = true := by decide +kernel
theorem finitePass : (List.range 10).all (finiteRowOK) = true := by
  rw [show List.range 10 = [0] ++ [1] ++ [2] ++ [3] ++ [4] ++ [5] ++ [6] ++ [7] ++ [8] ++ [9] by decide +kernel]
  simp only [List.all_append,finitePassBlock000,finitePassBlock001,finitePassBlock002,finitePassBlock003,finitePassBlock004,finitePassBlock005,finitePassBlock006,finitePassBlock007,finitePassBlock008,finitePassBlock009,Bool.and_self]

end Frankl.Certificate.Data.Fast
