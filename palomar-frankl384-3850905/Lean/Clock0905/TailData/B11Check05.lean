module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage40 : batchTest batch11 40 batch11Tabs[40] = true := by decide +kernel
theorem batch11Stage41 : batchTest batch11 41 batch11Tabs[41] = true := by decide +kernel
theorem batch11Stage42 : batchTest batch11 42 batch11Tabs[42] = true := by decide +kernel
theorem batch11Stage43 : batchTest batch11 43 batch11Tabs[43] = true := by decide +kernel
theorem batch11Stage44 : batchTest batch11 44 batch11Tabs[44] = true := by decide +kernel
theorem batch11Stage45 : batchTest batch11 45 batch11Tabs[45] = true := by decide +kernel
theorem batch11Stage46 : batchTest batch11 46 batch11Tabs[46] = true := by decide +kernel
theorem batch11Stage47 : batchTest batch11 47 batch11Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
