module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage80 : batchTest batch12 80 batch12Tabs[80] = true := by decide +kernel
theorem batch12Stage81 : batchTest batch12 81 batch12Tabs[81] = true := by decide +kernel
theorem batch12Stage82 : batchTest batch12 82 batch12Tabs[82] = true := by decide +kernel
theorem batch12Stage83 : batchTest batch12 83 batch12Tabs[83] = true := by decide +kernel
theorem batch12Stage84 : batchTest batch12 84 batch12Tabs[84] = true := by decide +kernel
theorem batch12Stage85 : batchTest batch12 85 batch12Tabs[85] = true := by decide +kernel
theorem batch12Stage86 : batchTest batch12 86 batch12Tabs[86] = true := by decide +kernel
theorem batch12Stage87 : batchTest batch12 87 batch12Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
