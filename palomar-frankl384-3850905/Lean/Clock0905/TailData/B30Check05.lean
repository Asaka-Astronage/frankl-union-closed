module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage40 : batchTest batch30 40 batch30Tabs[40] = true := by decide +kernel
theorem batch30Stage41 : batchTest batch30 41 batch30Tabs[41] = true := by decide +kernel
theorem batch30Stage42 : batchTest batch30 42 batch30Tabs[42] = true := by decide +kernel
theorem batch30Stage43 : batchTest batch30 43 batch30Tabs[43] = true := by decide +kernel
theorem batch30Stage44 : batchTest batch30 44 batch30Tabs[44] = true := by decide +kernel
theorem batch30Stage45 : batchTest batch30 45 batch30Tabs[45] = true := by decide +kernel
theorem batch30Stage46 : batchTest batch30 46 batch30Tabs[46] = true := by decide +kernel
theorem batch30Stage47 : batchTest batch30 47 batch30Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
