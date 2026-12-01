module

public import Clock0905.TailData.B25Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch25Stage96 : batchTest batch25 96 batch25Tabs[96] = true := by decide +kernel
theorem batch25Stage97 : batchTest batch25 97 batch25Tabs[97] = true := by decide +kernel
theorem batch25Stage98 : batchTest batch25 98 batch25Tabs[98] = true := by decide +kernel
theorem batch25Stage99 : batchTest batch25 99 batch25Tabs[99] = true := by decide +kernel
theorem batch25Stage100 : batchTest batch25 100 batch25Tabs[100] = true := by decide +kernel
theorem batch25Stage101 : batchTest batch25 101 batch25Tabs[101] = true := by decide +kernel
theorem batch25Stage102 : batchTest batch25 102 batch25Tabs[102] = true := by decide +kernel
theorem batch25Stage103 : batchTest batch25 103 batch25Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
