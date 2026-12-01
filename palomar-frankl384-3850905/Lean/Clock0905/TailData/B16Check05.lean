module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage40 : batchTest batch16 40 batch16Tabs[40] = true := by decide +kernel
theorem batch16Stage41 : batchTest batch16 41 batch16Tabs[41] = true := by decide +kernel
theorem batch16Stage42 : batchTest batch16 42 batch16Tabs[42] = true := by decide +kernel
theorem batch16Stage43 : batchTest batch16 43 batch16Tabs[43] = true := by decide +kernel
theorem batch16Stage44 : batchTest batch16 44 batch16Tabs[44] = true := by decide +kernel
theorem batch16Stage45 : batchTest batch16 45 batch16Tabs[45] = true := by decide +kernel
theorem batch16Stage46 : batchTest batch16 46 batch16Tabs[46] = true := by decide +kernel
theorem batch16Stage47 : batchTest batch16 47 batch16Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
