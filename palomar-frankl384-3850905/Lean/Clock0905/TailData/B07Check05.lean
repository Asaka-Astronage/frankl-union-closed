module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage40 : batchTest batch7 40 batch7Tabs[40] = true := by decide +kernel
theorem batch7Stage41 : batchTest batch7 41 batch7Tabs[41] = true := by decide +kernel
theorem batch7Stage42 : batchTest batch7 42 batch7Tabs[42] = true := by decide +kernel
theorem batch7Stage43 : batchTest batch7 43 batch7Tabs[43] = true := by decide +kernel
theorem batch7Stage44 : batchTest batch7 44 batch7Tabs[44] = true := by decide +kernel
theorem batch7Stage45 : batchTest batch7 45 batch7Tabs[45] = true := by decide +kernel
theorem batch7Stage46 : batchTest batch7 46 batch7Tabs[46] = true := by decide +kernel
theorem batch7Stage47 : batchTest batch7 47 batch7Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
