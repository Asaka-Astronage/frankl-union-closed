module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage40 : batchTest batch3 40 batch3Tabs[40] = true := by decide +kernel
theorem batch3Stage41 : batchTest batch3 41 batch3Tabs[41] = true := by decide +kernel
theorem batch3Stage42 : batchTest batch3 42 batch3Tabs[42] = true := by decide +kernel
theorem batch3Stage43 : batchTest batch3 43 batch3Tabs[43] = true := by decide +kernel
theorem batch3Stage44 : batchTest batch3 44 batch3Tabs[44] = true := by decide +kernel
theorem batch3Stage45 : batchTest batch3 45 batch3Tabs[45] = true := by decide +kernel
theorem batch3Stage46 : batchTest batch3 46 batch3Tabs[46] = true := by decide +kernel
theorem batch3Stage47 : batchTest batch3 47 batch3Tabs[47] = true := by decide +kernel

end Frankl.Clock0905.Data
