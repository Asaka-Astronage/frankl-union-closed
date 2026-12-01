module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage40 : batchTest batch4 40 batch4Tabs[40] = true := by decide +kernel
theorem batch4Stage41 : batchTest batch4 41 batch4Tabs[41] = true := by decide +kernel
theorem batch4Stage42 : batchTest batch4 42 batch4Tabs[42] = true := by decide +kernel
theorem batch4Stage43 : batchTest batch4 43 batch4Tabs[43] = true := by decide +kernel
theorem batch4Stage44 : batchTest batch4 44 batch4Tabs[44] = true := by decide +kernel
theorem batch4Stage45 : batchTest batch4 45 batch4Tabs[45] = true := by decide +kernel
theorem batch4Stage46 : batchTest batch4 46 batch4Tabs[46] = true := by decide +kernel
theorem batch4Stage47 : batchTest batch4 47 batch4Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
