module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage80 : batchTest batch3 80 batch3Tabs[80] = true := by decide +kernel
theorem batch3Stage81 : batchTest batch3 81 batch3Tabs[81] = true := by decide +kernel
theorem batch3Stage82 : batchTest batch3 82 batch3Tabs[82] = true := by decide +kernel
theorem batch3Stage83 : batchTest batch3 83 batch3Tabs[83] = true := by decide +kernel
theorem batch3Stage84 : batchTest batch3 84 batch3Tabs[84] = true := by decide +kernel
theorem batch3Stage85 : batchTest batch3 85 batch3Tabs[85] = true := by decide +kernel
theorem batch3Stage86 : batchTest batch3 86 batch3Tabs[86] = true := by decide +kernel
theorem batch3Stage87 : batchTest batch3 87 batch3Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
