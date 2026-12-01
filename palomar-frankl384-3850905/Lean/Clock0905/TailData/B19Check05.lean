module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage40 : batchTest batch19 40 batch19Tabs[40] = true := by decide +kernel
theorem batch19Stage41 : batchTest batch19 41 batch19Tabs[41] = true := by decide +kernel
theorem batch19Stage42 : batchTest batch19 42 batch19Tabs[42] = true := by decide +kernel
theorem batch19Stage43 : batchTest batch19 43 batch19Tabs[43] = true := by decide +kernel
theorem batch19Stage44 : batchTest batch19 44 batch19Tabs[44] = true := by decide +kernel
theorem batch19Stage45 : batchTest batch19 45 batch19Tabs[45] = true := by decide +kernel
theorem batch19Stage46 : batchTest batch19 46 batch19Tabs[46] = true := by decide +kernel
theorem batch19Stage47 : batchTest batch19 47 batch19Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
