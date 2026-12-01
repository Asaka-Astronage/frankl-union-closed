module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage96 : batchTest batch20 96 batch20Tabs[96] = true := by decide +kernel
theorem batch20Stage97 : batchTest batch20 97 batch20Tabs[97] = true := by decide +kernel
theorem batch20Stage98 : batchTest batch20 98 batch20Tabs[98] = true := by decide +kernel
theorem batch20Stage99 : batchTest batch20 99 batch20Tabs[99] = true := by decide +kernel
theorem batch20Stage100 : batchTest batch20 100 batch20Tabs[100] = true := by decide +kernel
theorem batch20Stage101 : batchTest batch20 101 batch20Tabs[101] = true := by decide +kernel
theorem batch20Stage102 : batchTest batch20 102 batch20Tabs[102] = true := by decide +kernel
theorem batch20Stage103 : batchTest batch20 103 batch20Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
