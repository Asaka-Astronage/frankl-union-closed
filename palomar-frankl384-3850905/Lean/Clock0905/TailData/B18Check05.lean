module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage40 : batchTest batch18 40 batch18Tabs[40] = true := by decide +kernel
theorem batch18Stage41 : batchTest batch18 41 batch18Tabs[41] = true := by decide +kernel
theorem batch18Stage42 : batchTest batch18 42 batch18Tabs[42] = true := by decide +kernel
theorem batch18Stage43 : batchTest batch18 43 batch18Tabs[43] = true := by decide +kernel
theorem batch18Stage44 : batchTest batch18 44 batch18Tabs[44] = true := by decide +kernel
theorem batch18Stage45 : batchTest batch18 45 batch18Tabs[45] = true := by decide +kernel
theorem batch18Stage46 : batchTest batch18 46 batch18Tabs[46] = true := by decide +kernel
theorem batch18Stage47 : batchTest batch18 47 batch18Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
