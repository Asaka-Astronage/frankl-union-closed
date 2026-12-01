module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage40 : batchTest batch12 40 batch12Tabs[40] = true := by decide +kernel
theorem batch12Stage41 : batchTest batch12 41 batch12Tabs[41] = true := by decide +kernel
theorem batch12Stage42 : batchTest batch12 42 batch12Tabs[42] = true := by decide +kernel
theorem batch12Stage43 : batchTest batch12 43 batch12Tabs[43] = true := by decide +kernel
theorem batch12Stage44 : batchTest batch12 44 batch12Tabs[44] = true := by decide +kernel
theorem batch12Stage45 : batchTest batch12 45 batch12Tabs[45] = true := by decide +kernel
theorem batch12Stage46 : batchTest batch12 46 batch12Tabs[46] = true := by decide +kernel
theorem batch12Stage47 : batchTest batch12 47 batch12Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
