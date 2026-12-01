module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage40 : batchTest batch23 40 batch23Tabs[40] = true := by decide +kernel
theorem batch23Stage41 : batchTest batch23 41 batch23Tabs[41] = true := by decide +kernel
theorem batch23Stage42 : batchTest batch23 42 batch23Tabs[42] = true := by decide +kernel
theorem batch23Stage43 : batchTest batch23 43 batch23Tabs[43] = true := by decide +kernel
theorem batch23Stage44 : batchTest batch23 44 batch23Tabs[44] = true := by decide +kernel
theorem batch23Stage45 : batchTest batch23 45 batch23Tabs[45] = true := by decide +kernel
theorem batch23Stage46 : batchTest batch23 46 batch23Tabs[46] = true := by decide +kernel
theorem batch23Stage47 : batchTest batch23 47 batch23Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
