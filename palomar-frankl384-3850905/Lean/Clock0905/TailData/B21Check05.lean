module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage40 : batchTest batch21 40 batch21Tabs[40] = true := by decide +kernel
theorem batch21Stage41 : batchTest batch21 41 batch21Tabs[41] = true := by decide +kernel
theorem batch21Stage42 : batchTest batch21 42 batch21Tabs[42] = true := by decide +kernel
theorem batch21Stage43 : batchTest batch21 43 batch21Tabs[43] = true := by decide +kernel
theorem batch21Stage44 : batchTest batch21 44 batch21Tabs[44] = true := by decide +kernel
theorem batch21Stage45 : batchTest batch21 45 batch21Tabs[45] = true := by decide +kernel
theorem batch21Stage46 : batchTest batch21 46 batch21Tabs[46] = true := by decide +kernel
theorem batch21Stage47 : batchTest batch21 47 batch21Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
