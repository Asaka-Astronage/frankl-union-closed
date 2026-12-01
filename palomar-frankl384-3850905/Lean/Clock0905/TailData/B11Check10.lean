module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage80 : batchTest batch11 80 batch11Tabs[80] = true := by decide +kernel
theorem batch11Stage81 : batchTest batch11 81 batch11Tabs[81] = true := by decide +kernel
theorem batch11Stage82 : batchTest batch11 82 batch11Tabs[82] = true := by decide +kernel
theorem batch11Stage83 : batchTest batch11 83 batch11Tabs[83] = true := by decide +kernel
theorem batch11Stage84 : batchTest batch11 84 batch11Tabs[84] = true := by decide +kernel
theorem batch11Stage85 : batchTest batch11 85 batch11Tabs[85] = true := by decide +kernel
theorem batch11Stage86 : batchTest batch11 86 batch11Tabs[86] = true := by decide +kernel
theorem batch11Stage87 : batchTest batch11 87 batch11Tabs[87] = true := by decide +kernel

end Frankl.Clock0905.Data
