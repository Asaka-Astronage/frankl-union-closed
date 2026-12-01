module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage40 : batchTest batch26 40 batch26Tabs[40] = true := by decide +kernel
theorem batch26Stage41 : batchTest batch26 41 batch26Tabs[41] = true := by decide +kernel
theorem batch26Stage42 : batchTest batch26 42 batch26Tabs[42] = true := by decide +kernel
theorem batch26Stage43 : batchTest batch26 43 batch26Tabs[43] = true := by decide +kernel
theorem batch26Stage44 : batchTest batch26 44 batch26Tabs[44] = true := by decide +kernel
theorem batch26Stage45 : batchTest batch26 45 batch26Tabs[45] = true := by decide +kernel
theorem batch26Stage46 : batchTest batch26 46 batch26Tabs[46] = true := by decide +kernel
theorem batch26Stage47 : batchTest batch26 47 batch26Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
