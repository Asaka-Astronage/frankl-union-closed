module

public import Clock0905.TailData.B21Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch21Stage72 : batchTest batch21 72 batch21Tabs[72] = true := by decide +kernel
theorem batch21Stage73 : batchTest batch21 73 batch21Tabs[73] = true := by decide +kernel
theorem batch21Stage74 : batchTest batch21 74 batch21Tabs[74] = true := by decide +kernel
theorem batch21Stage75 : batchTest batch21 75 batch21Tabs[75] = true := by decide +kernel
theorem batch21Stage76 : batchTest batch21 76 batch21Tabs[76] = true := by decide +kernel
theorem batch21Stage77 : batchTest batch21 77 batch21Tabs[77] = true := by decide +kernel
theorem batch21Stage78 : batchTest batch21 78 batch21Tabs[78] = true := by decide +kernel
theorem batch21Stage79 : batchTest batch21 79 batch21Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
