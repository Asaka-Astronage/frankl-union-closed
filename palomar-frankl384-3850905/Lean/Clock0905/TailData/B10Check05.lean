module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage40 : batchTest batch10 40 batch10Tabs[40] = true := by decide +kernel
theorem batch10Stage41 : batchTest batch10 41 batch10Tabs[41] = true := by decide +kernel
theorem batch10Stage42 : batchTest batch10 42 batch10Tabs[42] = true := by decide +kernel
theorem batch10Stage43 : batchTest batch10 43 batch10Tabs[43] = true := by decide +kernel
theorem batch10Stage44 : batchTest batch10 44 batch10Tabs[44] = true := by decide +kernel
theorem batch10Stage45 : batchTest batch10 45 batch10Tabs[45] = true := by decide +kernel
theorem batch10Stage46 : batchTest batch10 46 batch10Tabs[46] = true := by decide +kernel
theorem batch10Stage47 : batchTest batch10 47 batch10Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
