module

public import Clock0905.TailData.B08Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch8Stage72 : batchTest batch8 72 batch8Tabs[72] = true := by decide +kernel
theorem batch8Stage73 : batchTest batch8 73 batch8Tabs[73] = true := by decide +kernel
theorem batch8Stage74 : batchTest batch8 74 batch8Tabs[74] = true := by decide +kernel
theorem batch8Stage75 : batchTest batch8 75 batch8Tabs[75] = true := by decide +kernel
theorem batch8Stage76 : batchTest batch8 76 batch8Tabs[76] = true := by decide +kernel
theorem batch8Stage77 : batchTest batch8 77 batch8Tabs[77] = true := by decide +kernel
theorem batch8Stage78 : batchTest batch8 78 batch8Tabs[78] = true := by decide +kernel
theorem batch8Stage79 : batchTest batch8 79 batch8Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
