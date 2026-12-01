module

public import Clock0905.TailData.B18Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch18Stage72 : batchTest batch18 72 batch18Tabs[72] = true := by decide +kernel
theorem batch18Stage73 : batchTest batch18 73 batch18Tabs[73] = true := by decide +kernel
theorem batch18Stage74 : batchTest batch18 74 batch18Tabs[74] = true := by decide +kernel
theorem batch18Stage75 : batchTest batch18 75 batch18Tabs[75] = true := by decide +kernel
theorem batch18Stage76 : batchTest batch18 76 batch18Tabs[76] = true := by decide +kernel
theorem batch18Stage77 : batchTest batch18 77 batch18Tabs[77] = true := by decide +kernel
theorem batch18Stage78 : batchTest batch18 78 batch18Tabs[78] = true := by decide +kernel
theorem batch18Stage79 : batchTest batch18 79 batch18Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
