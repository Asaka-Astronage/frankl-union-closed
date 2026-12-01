module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage24 : batchTest batch9 24 batch9Tabs[24] = true := by decide +kernel
theorem batch9Stage25 : batchTest batch9 25 batch9Tabs[25] = true := by decide +kernel
theorem batch9Stage26 : batchTest batch9 26 batch9Tabs[26] = true := by decide +kernel
theorem batch9Stage27 : batchTest batch9 27 batch9Tabs[27] = true := by decide +kernel
theorem batch9Stage28 : batchTest batch9 28 batch9Tabs[28] = true := by decide +kernel
theorem batch9Stage29 : batchTest batch9 29 batch9Tabs[29] = true := by decide +kernel
theorem batch9Stage30 : batchTest batch9 30 batch9Tabs[30] = true := by decide +kernel
theorem batch9Stage31 : batchTest batch9 31 batch9Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
