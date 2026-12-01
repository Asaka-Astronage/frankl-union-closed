module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage64 : batchTest batch13 64 batch13Tabs[64] = true := by decide +kernel
theorem batch13Stage65 : batchTest batch13 65 batch13Tabs[65] = true := by decide +kernel
theorem batch13Stage66 : batchTest batch13 66 batch13Tabs[66] = true := by decide +kernel
theorem batch13Stage67 : batchTest batch13 67 batch13Tabs[67] = true := by decide +kernel
theorem batch13Stage68 : batchTest batch13 68 batch13Tabs[68] = true := by decide +kernel
theorem batch13Stage69 : batchTest batch13 69 batch13Tabs[69] = true := by decide +kernel
theorem batch13Stage70 : batchTest batch13 70 batch13Tabs[70] = true := by decide +kernel
theorem batch13Stage71 : batchTest batch13 71 batch13Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
