module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage80 : batchTest batch13 80 batch13Tabs[80] = true := by decide +kernel
theorem batch13Stage81 : batchTest batch13 81 batch13Tabs[81] = true := by decide +kernel
theorem batch13Stage82 : batchTest batch13 82 batch13Tabs[82] = true := by decide +kernel
theorem batch13Stage83 : batchTest batch13 83 batch13Tabs[83] = true := by decide +kernel
theorem batch13Stage84 : batchTest batch13 84 batch13Tabs[84] = true := by decide +kernel
theorem batch13Stage85 : batchTest batch13 85 batch13Tabs[85] = true := by decide +kernel
theorem batch13Stage86 : batchTest batch13 86 batch13Tabs[86] = true := by decide +kernel
theorem batch13Stage87 : batchTest batch13 87 batch13Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
