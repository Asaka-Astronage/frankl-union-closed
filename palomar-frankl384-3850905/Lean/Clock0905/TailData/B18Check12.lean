module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage96 : batchTest batch18 96 batch18Tabs[96] = true := by decide +kernel
theorem batch18Stage97 : batchTest batch18 97 batch18Tabs[97] = true := by decide +kernel
theorem batch18Stage98 : batchTest batch18 98 batch18Tabs[98] = true := by decide +kernel
theorem batch18Stage99 : batchTest batch18 99 batch18Tabs[99] = true := by decide +kernel
theorem batch18Stage100 : batchTest batch18 100 batch18Tabs[100] = true := by decide +kernel
theorem batch18Stage101 : batchTest batch18 101 batch18Tabs[101] = true := by decide +kernel
theorem batch18Stage102 : batchTest batch18 102 batch18Tabs[102] = true := by decide +kernel
theorem batch18Stage103 : batchTest batch18 103 batch18Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
