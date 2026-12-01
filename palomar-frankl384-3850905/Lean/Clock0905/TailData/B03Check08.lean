module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage64 : batchTest batch3 64 batch3Tabs[64] = true := by decide +kernel
theorem batch3Stage65 : batchTest batch3 65 batch3Tabs[65] = true := by decide +kernel
theorem batch3Stage66 : batchTest batch3 66 batch3Tabs[66] = true := by decide +kernel
theorem batch3Stage67 : batchTest batch3 67 batch3Tabs[67] = true := by decide +kernel
theorem batch3Stage68 : batchTest batch3 68 batch3Tabs[68] = true := by decide +kernel
theorem batch3Stage69 : batchTest batch3 69 batch3Tabs[69] = true := by decide +kernel
theorem batch3Stage70 : batchTest batch3 70 batch3Tabs[70] = true := by decide +kernel
theorem batch3Stage71 : batchTest batch3 71 batch3Tabs[71] = true := by decide +kernel

end Frankl.Clock0905.Data
