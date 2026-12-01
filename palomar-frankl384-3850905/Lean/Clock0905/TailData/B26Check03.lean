module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage24 : batchTest batch26 24 batch26Tabs[24] = true := by decide +kernel
theorem batch26Stage25 : batchTest batch26 25 batch26Tabs[25] = true := by decide +kernel
theorem batch26Stage26 : batchTest batch26 26 batch26Tabs[26] = true := by decide +kernel
theorem batch26Stage27 : batchTest batch26 27 batch26Tabs[27] = true := by decide +kernel
theorem batch26Stage28 : batchTest batch26 28 batch26Tabs[28] = true := by decide +kernel
theorem batch26Stage29 : batchTest batch26 29 batch26Tabs[29] = true := by decide +kernel
theorem batch26Stage30 : batchTest batch26 30 batch26Tabs[30] = true := by decide +kernel
theorem batch26Stage31 : batchTest batch26 31 batch26Tabs[31] = true := by decide +kernel

end Frankl.Clock0905.Data
