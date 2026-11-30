module

public import CertData.Fast.Checks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

private theorem spectralPassBlock000 : ([0] : List ℕ).all (spectralRowOK) = true := by decide +kernel
private theorem spectralPassBlock001 : ([1] : List ℕ).all (spectralRowOK) = true := by decide +kernel
private theorem spectralPassBlock002 : ([2] : List ℕ).all (spectralRowOK) = true := by decide +kernel
private theorem spectralPassBlock003 : ([3] : List ℕ).all (spectralRowOK) = true := by decide +kernel
theorem spectralPass : (List.range 4).all (spectralRowOK) = true := by
  rw [show List.range 4 = [0] ++ [1] ++ [2] ++ [3] by decide +kernel]
  simp only [List.all_append,spectralPassBlock000,spectralPassBlock001,spectralPassBlock002,spectralPassBlock003,Bool.and_self]

end Frankl.Certificate.Data.Fast
