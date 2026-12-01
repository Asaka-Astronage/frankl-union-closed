module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage40 : batchTest batch14 40 batch14Tabs[40] = true := by decide +kernel
theorem batch14Stage41 : batchTest batch14 41 batch14Tabs[41] = true := by decide +kernel
theorem batch14Stage42 : batchTest batch14 42 batch14Tabs[42] = true := by decide +kernel
theorem batch14Stage43 : batchTest batch14 43 batch14Tabs[43] = true := by decide +kernel
theorem batch14Stage44 : batchTest batch14 44 batch14Tabs[44] = true := by decide +kernel
theorem batch14Stage45 : batchTest batch14 45 batch14Tabs[45] = true := by decide +kernel
theorem batch14Stage46 : batchTest batch14 46 batch14Tabs[46] = true := by decide +kernel
theorem batch14Stage47 : batchTest batch14 47 batch14Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
