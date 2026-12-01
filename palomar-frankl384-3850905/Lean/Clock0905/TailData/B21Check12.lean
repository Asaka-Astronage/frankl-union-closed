module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage96 : batchTest batch21 96 batch21Tabs[96] = true := by decide +kernel
theorem batch21Stage97 : batchTest batch21 97 batch21Tabs[97] = true := by decide +kernel
theorem batch21Stage98 : batchTest batch21 98 batch21Tabs[98] = true := by decide +kernel
theorem batch21Stage99 : batchTest batch21 99 batch21Tabs[99] = true := by decide +kernel
theorem batch21Stage100 : batchTest batch21 100 batch21Tabs[100] = true := by decide +kernel
theorem batch21Stage101 : batchTest batch21 101 batch21Tabs[101] = true := by decide +kernel
theorem batch21Stage102 : batchTest batch21 102 batch21Tabs[102] = true := by decide +kernel
theorem batch21Stage103 : batchTest batch21 103 batch21Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
