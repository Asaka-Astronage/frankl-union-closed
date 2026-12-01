module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage40 : batchTest batch5 40 batch5Tabs[40] = true := by decide +kernel
theorem batch5Stage41 : batchTest batch5 41 batch5Tabs[41] = true := by decide +kernel
theorem batch5Stage42 : batchTest batch5 42 batch5Tabs[42] = true := by decide +kernel
theorem batch5Stage43 : batchTest batch5 43 batch5Tabs[43] = true := by decide +kernel
theorem batch5Stage44 : batchTest batch5 44 batch5Tabs[44] = true := by decide +kernel
theorem batch5Stage45 : batchTest batch5 45 batch5Tabs[45] = true := by decide +kernel
theorem batch5Stage46 : batchTest batch5 46 batch5Tabs[46] = true := by decide +kernel
theorem batch5Stage47 : batchTest batch5 47 batch5Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
