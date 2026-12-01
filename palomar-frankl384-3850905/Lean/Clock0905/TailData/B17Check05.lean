module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage40 : batchTest batch17 40 batch17Tabs[40] = true := by decide +kernel
theorem batch17Stage41 : batchTest batch17 41 batch17Tabs[41] = true := by decide +kernel
theorem batch17Stage42 : batchTest batch17 42 batch17Tabs[42] = true := by decide +kernel
theorem batch17Stage43 : batchTest batch17 43 batch17Tabs[43] = true := by decide +kernel
theorem batch17Stage44 : batchTest batch17 44 batch17Tabs[44] = true := by decide +kernel
theorem batch17Stage45 : batchTest batch17 45 batch17Tabs[45] = true := by decide +kernel
theorem batch17Stage46 : batchTest batch17 46 batch17Tabs[46] = true := by decide +kernel
theorem batch17Stage47 : batchTest batch17 47 batch17Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
