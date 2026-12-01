module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage16 : batchTest batch3 16 batch3Tabs[16] = true := by decide +kernel
theorem batch3Stage17 : batchTest batch3 17 batch3Tabs[17] = true := by decide +kernel
theorem batch3Stage18 : batchTest batch3 18 batch3Tabs[18] = true := by decide +kernel
theorem batch3Stage19 : batchTest batch3 19 batch3Tabs[19] = true := by decide +kernel
theorem batch3Stage20 : batchTest batch3 20 batch3Tabs[20] = true := by decide +kernel
theorem batch3Stage21 : batchTest batch3 21 batch3Tabs[21] = true := by decide +kernel
theorem batch3Stage22 : batchTest batch3 22 batch3Tabs[22] = true := by decide +kernel
theorem batch3Stage23 : batchTest batch3 23 batch3Tabs[23] = true := by decide +kernel

end Frankl.Clock0905.Data
