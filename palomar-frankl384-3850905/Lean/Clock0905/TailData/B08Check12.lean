module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage96 : batchTest batch8 96 batch8Tabs[96] = true := by decide +kernel
theorem batch8Stage97 : batchTest batch8 97 batch8Tabs[97] = true := by decide +kernel
theorem batch8Stage98 : batchTest batch8 98 batch8Tabs[98] = true := by decide +kernel
theorem batch8Stage99 : batchTest batch8 99 batch8Tabs[99] = true := by decide +kernel
theorem batch8Stage100 : batchTest batch8 100 batch8Tabs[100] = true := by decide +kernel
theorem batch8Stage101 : batchTest batch8 101 batch8Tabs[101] = true := by decide +kernel
theorem batch8Stage102 : batchTest batch8 102 batch8Tabs[102] = true := by decide +kernel
theorem batch8Stage103 : batchTest batch8 103 batch8Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
