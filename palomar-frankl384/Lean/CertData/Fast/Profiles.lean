module

public import CertData.Fast.Checks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

private theorem heightsPassBlock000 : ([0] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock001 : ([1] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock002 : ([2] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock003 : ([3] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock004 : ([4] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock005 : ([5] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock006 : ([6] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock007 : ([7] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock008 : ([8] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock009 : ([9] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock010 : ([10] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock011 : ([11] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock012 : ([12] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock013 : ([13] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock014 : ([14] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock015 : ([15] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock016 : ([16] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock017 : ([17] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock018 : ([18] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock019 : ([19] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock020 : ([20] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock021 : ([21] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock022 : ([22] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock023 : ([23] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock024 : ([24] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock025 : ([25] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock026 : ([26] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock027 : ([27] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock028 : ([28] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock029 : ([29] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock030 : ([30] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock031 : ([31] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock032 : ([32] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock033 : ([33] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock034 : ([34] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock035 : ([35] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock036 : ([36] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock037 : ([37] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock038 : ([38] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock039 : ([39] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock040 : ([40] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock041 : ([41] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock042 : ([42] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock043 : ([43] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock044 : ([44] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock045 : ([45] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock046 : ([46] : List ℕ).all (profileStageOK) = true := by decide +kernel
private theorem heightsPassBlock047 : ([47] : List ℕ).all (profileStageOK) = true := by decide +kernel
theorem heightsPass : (List.range 48).all (profileStageOK) = true := by
  rw [show List.range 48 = [0] ++ [1] ++ [2] ++ [3] ++ [4] ++ [5] ++ [6] ++ [7] ++ [8] ++ [9] ++ [10] ++ [11] ++ [12] ++ [13] ++ [14] ++ [15] ++ [16] ++ [17] ++ [18] ++ [19] ++ [20] ++ [21] ++ [22] ++ [23] ++ [24] ++ [25] ++ [26] ++ [27] ++ [28] ++ [29] ++ [30] ++ [31] ++ [32] ++ [33] ++ [34] ++ [35] ++ [36] ++ [37] ++ [38] ++ [39] ++ [40] ++ [41] ++ [42] ++ [43] ++ [44] ++ [45] ++ [46] ++ [47] by decide +kernel]
  simp only [List.all_append,heightsPassBlock000,heightsPassBlock001,heightsPassBlock002,heightsPassBlock003,heightsPassBlock004,heightsPassBlock005,heightsPassBlock006,heightsPassBlock007,heightsPassBlock008,heightsPassBlock009,heightsPassBlock010,heightsPassBlock011,heightsPassBlock012,heightsPassBlock013,heightsPassBlock014,heightsPassBlock015,heightsPassBlock016,heightsPassBlock017,heightsPassBlock018,heightsPassBlock019,heightsPassBlock020,heightsPassBlock021,heightsPassBlock022,heightsPassBlock023,heightsPassBlock024,heightsPassBlock025,heightsPassBlock026,heightsPassBlock027,heightsPassBlock028,heightsPassBlock029,heightsPassBlock030,heightsPassBlock031,heightsPassBlock032,heightsPassBlock033,heightsPassBlock034,heightsPassBlock035,heightsPassBlock036,heightsPassBlock037,heightsPassBlock038,heightsPassBlock039,heightsPassBlock040,heightsPassBlock041,heightsPassBlock042,heightsPassBlock043,heightsPassBlock044,heightsPassBlock045,heightsPassBlock046,heightsPassBlock047,Bool.and_self]

end Frankl.Certificate.Data.Fast
