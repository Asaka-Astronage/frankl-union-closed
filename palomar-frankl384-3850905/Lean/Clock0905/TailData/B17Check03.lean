module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage24 : batchTest batch17 24 batch17Tabs[24] = true := by decide +kernel
theorem batch17Stage25 : batchTest batch17 25 batch17Tabs[25] = true := by decide +kernel
theorem batch17Stage26 : batchTest batch17 26 batch17Tabs[26] = true := by decide +kernel
theorem batch17Stage27 : batchTest batch17 27 batch17Tabs[27] = true := by decide +kernel
theorem batch17Stage28 : batchTest batch17 28 batch17Tabs[28] = true := by decide +kernel
theorem batch17Stage29 : batchTest batch17 29 batch17Tabs[29] = true := by decide +kernel
theorem batch17Stage30 : batchTest batch17 30 batch17Tabs[30] = true := by decide +kernel
theorem batch17Stage31 : batchTest batch17 31 batch17Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
