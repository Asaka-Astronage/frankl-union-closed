module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage96 : batchTest batch4 96 batch4Tabs[96] = true := by decide +kernel
theorem batch4Stage97 : batchTest batch4 97 batch4Tabs[97] = true := by decide +kernel
theorem batch4Stage98 : batchTest batch4 98 batch4Tabs[98] = true := by decide +kernel
theorem batch4Stage99 : batchTest batch4 99 batch4Tabs[99] = true := by decide +kernel
theorem batch4Stage100 : batchTest batch4 100 batch4Tabs[100] = true := by decide +kernel
theorem batch4Stage101 : batchTest batch4 101 batch4Tabs[101] = true := by decide +kernel
theorem batch4Stage102 : batchTest batch4 102 batch4Tabs[102] = true := by decide +kernel
theorem batch4Stage103 : batchTest batch4 103 batch4Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
