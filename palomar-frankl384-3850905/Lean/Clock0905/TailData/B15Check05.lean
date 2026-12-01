module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage40 : batchTest batch15 40 batch15Tabs[40] = true := by decide +kernel
theorem batch15Stage41 : batchTest batch15 41 batch15Tabs[41] = true := by decide +kernel
theorem batch15Stage42 : batchTest batch15 42 batch15Tabs[42] = true := by decide +kernel
theorem batch15Stage43 : batchTest batch15 43 batch15Tabs[43] = true := by decide +kernel
theorem batch15Stage44 : batchTest batch15 44 batch15Tabs[44] = true := by decide +kernel
theorem batch15Stage45 : batchTest batch15 45 batch15Tabs[45] = true := by decide +kernel
theorem batch15Stage46 : batchTest batch15 46 batch15Tabs[46] = true := by decide +kernel
theorem batch15Stage47 : batchTest batch15 47 batch15Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
