module

public import Clock0905.TailData.B22Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch22Stage40 : batchTest batch22 40 batch22Tabs[40] = true := by decide +kernel
theorem batch22Stage41 : batchTest batch22 41 batch22Tabs[41] = true := by decide +kernel
theorem batch22Stage42 : batchTest batch22 42 batch22Tabs[42] = true := by decide +kernel
theorem batch22Stage43 : batchTest batch22 43 batch22Tabs[43] = true := by decide +kernel
theorem batch22Stage44 : batchTest batch22 44 batch22Tabs[44] = true := by decide +kernel
theorem batch22Stage45 : batchTest batch22 45 batch22Tabs[45] = true := by decide +kernel
theorem batch22Stage46 : batchTest batch22 46 batch22Tabs[46] = true := by decide +kernel
theorem batch22Stage47 : batchTest batch22 47 batch22Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
