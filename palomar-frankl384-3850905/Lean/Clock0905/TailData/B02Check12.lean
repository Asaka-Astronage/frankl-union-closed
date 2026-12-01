module

public import Clock0905.TailData.B02Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch2Stage96 : batchTest batch2 96 batch2Tabs[96] = true := by decide +kernel
theorem batch2Stage97 : batchTest batch2 97 batch2Tabs[97] = true := by decide +kernel
theorem batch2Stage98 : batchTest batch2 98 batch2Tabs[98] = true := by decide +kernel
theorem batch2Stage99 : batchTest batch2 99 batch2Tabs[99] = true := by decide +kernel
theorem batch2Stage100 : batchTest batch2 100 batch2Tabs[100] = true := by decide +kernel
theorem batch2Stage101 : batchTest batch2 101 batch2Tabs[101] = true := by decide +kernel
theorem batch2Stage102 : batchTest batch2 102 batch2Tabs[102] = true := by decide +kernel
theorem batch2Stage103 : batchTest batch2 103 batch2Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
