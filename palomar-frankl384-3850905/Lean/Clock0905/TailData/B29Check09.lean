module

public import Clock0905.TailData.B29Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch29Stage72 : batchTest batch29 72 batch29Tabs[72] = true := by decide +kernel
theorem batch29Stage73 : batchTest batch29 73 batch29Tabs[73] = true := by decide +kernel
theorem batch29Stage74 : batchTest batch29 74 batch29Tabs[74] = true := by decide +kernel
theorem batch29Stage75 : batchTest batch29 75 batch29Tabs[75] = true := by decide +kernel
theorem batch29Stage76 : batchTest batch29 76 batch29Tabs[76] = true := by decide +kernel
theorem batch29Stage77 : batchTest batch29 77 batch29Tabs[77] = true := by decide +kernel
theorem batch29Stage78 : batchTest batch29 78 batch29Tabs[78] = true := by decide +kernel
theorem batch29Stage79 : batchTest batch29 79 batch29Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
