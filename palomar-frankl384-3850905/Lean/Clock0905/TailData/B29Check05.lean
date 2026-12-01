module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage40 : batchTest batch29 40 batch29Tabs[40] = true := by decide +kernel
theorem batch29Stage41 : batchTest batch29 41 batch29Tabs[41] = true := by decide +kernel
theorem batch29Stage42 : batchTest batch29 42 batch29Tabs[42] = true := by decide +kernel
theorem batch29Stage43 : batchTest batch29 43 batch29Tabs[43] = true := by decide +kernel
theorem batch29Stage44 : batchTest batch29 44 batch29Tabs[44] = true := by decide +kernel
theorem batch29Stage45 : batchTest batch29 45 batch29Tabs[45] = true := by decide +kernel
theorem batch29Stage46 : batchTest batch29 46 batch29Tabs[46] = true := by decide +kernel
theorem batch29Stage47 : batchTest batch29 47 batch29Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
