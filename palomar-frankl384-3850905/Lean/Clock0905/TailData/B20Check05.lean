module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage40 : batchTest batch20 40 batch20Tabs[40] = true := by decide +kernel
theorem batch20Stage41 : batchTest batch20 41 batch20Tabs[41] = true := by decide +kernel
theorem batch20Stage42 : batchTest batch20 42 batch20Tabs[42] = true := by decide +kernel
theorem batch20Stage43 : batchTest batch20 43 batch20Tabs[43] = true := by decide +kernel
theorem batch20Stage44 : batchTest batch20 44 batch20Tabs[44] = true := by decide +kernel
theorem batch20Stage45 : batchTest batch20 45 batch20Tabs[45] = true := by decide +kernel
theorem batch20Stage46 : batchTest batch20 46 batch20Tabs[46] = true := by decide +kernel
theorem batch20Stage47 : batchTest batch20 47 batch20Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
