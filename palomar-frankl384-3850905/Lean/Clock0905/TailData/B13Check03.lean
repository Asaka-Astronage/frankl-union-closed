module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage24 : batchTest batch13 24 batch13Tabs[24] = true := by decide +kernel
theorem batch13Stage25 : batchTest batch13 25 batch13Tabs[25] = true := by decide +kernel
theorem batch13Stage26 : batchTest batch13 26 batch13Tabs[26] = true := by decide +kernel
theorem batch13Stage27 : batchTest batch13 27 batch13Tabs[27] = true := by decide +kernel
theorem batch13Stage28 : batchTest batch13 28 batch13Tabs[28] = true := by decide +kernel
theorem batch13Stage29 : batchTest batch13 29 batch13Tabs[29] = true := by decide +kernel
theorem batch13Stage30 : batchTest batch13 30 batch13Tabs[30] = true := by decide +kernel
theorem batch13Stage31 : batchTest batch13 31 batch13Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
