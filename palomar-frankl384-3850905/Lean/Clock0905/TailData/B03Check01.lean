module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage8 : batchTest batch3 8 batch3Tabs[8] = true := by decide +kernel
theorem batch3Stage9 : batchTest batch3 9 batch3Tabs[9] = true := by decide +kernel
theorem batch3Stage10 : batchTest batch3 10 batch3Tabs[10] = true := by decide +kernel
theorem batch3Stage11 : batchTest batch3 11 batch3Tabs[11] = true := by decide +kernel
theorem batch3Stage12 : batchTest batch3 12 batch3Tabs[12] = true := by decide +kernel
theorem batch3Stage13 : batchTest batch3 13 batch3Tabs[13] = true := by decide +kernel
theorem batch3Stage14 : batchTest batch3 14 batch3Tabs[14] = true := by decide +kernel
theorem batch3Stage15 : batchTest batch3 15 batch3Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
