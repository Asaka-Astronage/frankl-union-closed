module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage40 : batchTest batch9 40 batch9Tabs[40] = true := by decide +kernel
theorem batch9Stage41 : batchTest batch9 41 batch9Tabs[41] = true := by decide +kernel
theorem batch9Stage42 : batchTest batch9 42 batch9Tabs[42] = true := by decide +kernel
theorem batch9Stage43 : batchTest batch9 43 batch9Tabs[43] = true := by decide +kernel
theorem batch9Stage44 : batchTest batch9 44 batch9Tabs[44] = true := by decide +kernel
theorem batch9Stage45 : batchTest batch9 45 batch9Tabs[45] = true := by decide +kernel
theorem batch9Stage46 : batchTest batch9 46 batch9Tabs[46] = true := by decide +kernel
theorem batch9Stage47 : batchTest batch9 47 batch9Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
