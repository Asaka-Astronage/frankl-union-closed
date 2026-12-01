module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage24 : batchTest batch7 24 batch7Tabs[24] = true := by decide +kernel
theorem batch7Stage25 : batchTest batch7 25 batch7Tabs[25] = true := by decide +kernel
theorem batch7Stage26 : batchTest batch7 26 batch7Tabs[26] = true := by decide +kernel
theorem batch7Stage27 : batchTest batch7 27 batch7Tabs[27] = true := by decide +kernel
theorem batch7Stage28 : batchTest batch7 28 batch7Tabs[28] = true := by decide +kernel
theorem batch7Stage29 : batchTest batch7 29 batch7Tabs[29] = true := by decide +kernel
theorem batch7Stage30 : batchTest batch7 30 batch7Tabs[30] = true := by decide +kernel
theorem batch7Stage31 : batchTest batch7 31 batch7Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
