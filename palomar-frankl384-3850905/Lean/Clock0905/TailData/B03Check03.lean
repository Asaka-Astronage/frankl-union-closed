module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage24 : batchTest batch3 24 batch3Tabs[24] = true := by decide +kernel
theorem batch3Stage25 : batchTest batch3 25 batch3Tabs[25] = true := by decide +kernel
theorem batch3Stage26 : batchTest batch3 26 batch3Tabs[26] = true := by decide +kernel
theorem batch3Stage27 : batchTest batch3 27 batch3Tabs[27] = true := by decide +kernel
theorem batch3Stage28 : batchTest batch3 28 batch3Tabs[28] = true := by decide +kernel
theorem batch3Stage29 : batchTest batch3 29 batch3Tabs[29] = true := by decide +kernel
theorem batch3Stage30 : batchTest batch3 30 batch3Tabs[30] = true := by decide +kernel
theorem batch3Stage31 : batchTest batch3 31 batch3Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
