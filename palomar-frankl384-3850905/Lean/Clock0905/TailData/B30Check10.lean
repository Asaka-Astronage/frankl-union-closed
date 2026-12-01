module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage80 : batchTest batch30 80 batch30Tabs[80] = true := by decide +kernel
theorem batch30Stage81 : batchTest batch30 81 batch30Tabs[81] = true := by decide +kernel
theorem batch30Stage82 : batchTest batch30 82 batch30Tabs[82] = true := by decide +kernel
theorem batch30Stage83 : batchTest batch30 83 batch30Tabs[83] = true := by decide +kernel
theorem batch30Stage84 : batchTest batch30 84 batch30Tabs[84] = true := by decide +kernel
theorem batch30Stage85 : batchTest batch30 85 batch30Tabs[85] = true := by decide +kernel
theorem batch30Stage86 : batchTest batch30 86 batch30Tabs[86] = true := by decide +kernel
theorem batch30Stage87 : batchTest batch30 87 batch30Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
