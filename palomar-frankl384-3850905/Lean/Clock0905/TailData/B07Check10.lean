module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage80 : batchTest batch7 80 batch7Tabs[80] = true := by decide +kernel
theorem batch7Stage81 : batchTest batch7 81 batch7Tabs[81] = true := by decide +kernel
theorem batch7Stage82 : batchTest batch7 82 batch7Tabs[82] = true := by decide +kernel
theorem batch7Stage83 : batchTest batch7 83 batch7Tabs[83] = true := by decide +kernel
theorem batch7Stage84 : batchTest batch7 84 batch7Tabs[84] = true := by decide +kernel
theorem batch7Stage85 : batchTest batch7 85 batch7Tabs[85] = true := by decide +kernel
theorem batch7Stage86 : batchTest batch7 86 batch7Tabs[86] = true := by decide +kernel
theorem batch7Stage87 : batchTest batch7 87 batch7Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
