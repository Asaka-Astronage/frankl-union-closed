module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage40 : batchTest batch24 40 batch24Tabs[40] = true := by decide +kernel
theorem batch24Stage41 : batchTest batch24 41 batch24Tabs[41] = true := by decide +kernel
theorem batch24Stage42 : batchTest batch24 42 batch24Tabs[42] = true := by decide +kernel
theorem batch24Stage43 : batchTest batch24 43 batch24Tabs[43] = true := by decide +kernel
theorem batch24Stage44 : batchTest batch24 44 batch24Tabs[44] = true := by decide +kernel
theorem batch24Stage45 : batchTest batch24 45 batch24Tabs[45] = true := by decide +kernel
theorem batch24Stage46 : batchTest batch24 46 batch24Tabs[46] = true := by decide +kernel
theorem batch24Stage47 : batchTest batch24 47 batch24Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
