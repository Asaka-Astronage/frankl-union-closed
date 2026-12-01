module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage40 : batchTest batch28 40 batch28Tabs[40] = true := by decide +kernel
theorem batch28Stage41 : batchTest batch28 41 batch28Tabs[41] = true := by decide +kernel
theorem batch28Stage42 : batchTest batch28 42 batch28Tabs[42] = true := by decide +kernel
theorem batch28Stage43 : batchTest batch28 43 batch28Tabs[43] = true := by decide +kernel
theorem batch28Stage44 : batchTest batch28 44 batch28Tabs[44] = true := by decide +kernel
theorem batch28Stage45 : batchTest batch28 45 batch28Tabs[45] = true := by decide +kernel
theorem batch28Stage46 : batchTest batch28 46 batch28Tabs[46] = true := by decide +kernel
theorem batch28Stage47 : batchTest batch28 47 batch28Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
