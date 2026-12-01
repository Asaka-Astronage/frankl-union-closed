module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage40 : batchTest batch27 40 batch27Tabs[40] = true := by decide +kernel
theorem batch27Stage41 : batchTest batch27 41 batch27Tabs[41] = true := by decide +kernel
theorem batch27Stage42 : batchTest batch27 42 batch27Tabs[42] = true := by decide +kernel
theorem batch27Stage43 : batchTest batch27 43 batch27Tabs[43] = true := by decide +kernel
theorem batch27Stage44 : batchTest batch27 44 batch27Tabs[44] = true := by decide +kernel
theorem batch27Stage45 : batchTest batch27 45 batch27Tabs[45] = true := by decide +kernel
theorem batch27Stage46 : batchTest batch27 46 batch27Tabs[46] = true := by decide +kernel
theorem batch27Stage47 : batchTest batch27 47 batch27Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
