module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage40 : batchTest batch1 40 batch1Tabs[40] = true := by decide +kernel
theorem batch1Stage41 : batchTest batch1 41 batch1Tabs[41] = true := by decide +kernel
theorem batch1Stage42 : batchTest batch1 42 batch1Tabs[42] = true := by decide +kernel
theorem batch1Stage43 : batchTest batch1 43 batch1Tabs[43] = true := by decide +kernel
theorem batch1Stage44 : batchTest batch1 44 batch1Tabs[44] = true := by decide +kernel
theorem batch1Stage45 : batchTest batch1 45 batch1Tabs[45] = true := by decide +kernel
theorem batch1Stage46 : batchTest batch1 46 batch1Tabs[46] = true := by decide +kernel
theorem batch1Stage47 : batchTest batch1 47 batch1Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
