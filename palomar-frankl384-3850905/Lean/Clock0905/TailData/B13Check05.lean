module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage40 : batchTest batch13 40 batch13Tabs[40] = true := by decide +kernel
theorem batch13Stage41 : batchTest batch13 41 batch13Tabs[41] = true := by decide +kernel
theorem batch13Stage42 : batchTest batch13 42 batch13Tabs[42] = true := by decide +kernel
theorem batch13Stage43 : batchTest batch13 43 batch13Tabs[43] = true := by decide +kernel
theorem batch13Stage44 : batchTest batch13 44 batch13Tabs[44] = true := by decide +kernel
theorem batch13Stage45 : batchTest batch13 45 batch13Tabs[45] = true := by decide +kernel
theorem batch13Stage46 : batchTest batch13 46 batch13Tabs[46] = true := by decide +kernel
theorem batch13Stage47 : batchTest batch13 47 batch13Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
