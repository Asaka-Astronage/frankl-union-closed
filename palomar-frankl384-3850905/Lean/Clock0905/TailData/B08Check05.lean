module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage40 : batchTest batch8 40 batch8Tabs[40] = true := by decide +kernel
theorem batch8Stage41 : batchTest batch8 41 batch8Tabs[41] = true := by decide +kernel
theorem batch8Stage42 : batchTest batch8 42 batch8Tabs[42] = true := by decide +kernel
theorem batch8Stage43 : batchTest batch8 43 batch8Tabs[43] = true := by decide +kernel
theorem batch8Stage44 : batchTest batch8 44 batch8Tabs[44] = true := by decide +kernel
theorem batch8Stage45 : batchTest batch8 45 batch8Tabs[45] = true := by decide +kernel
theorem batch8Stage46 : batchTest batch8 46 batch8Tabs[46] = true := by decide +kernel
theorem batch8Stage47 : batchTest batch8 47 batch8Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
