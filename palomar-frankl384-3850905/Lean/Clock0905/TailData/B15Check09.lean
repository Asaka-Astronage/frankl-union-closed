module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage72 : batchTest batch15 72 batch15Tabs[72] = true := by decide +kernel
theorem batch15Stage73 : batchTest batch15 73 batch15Tabs[73] = true := by decide +kernel
theorem batch15Stage74 : batchTest batch15 74 batch15Tabs[74] = true := by decide +kernel
theorem batch15Stage75 : batchTest batch15 75 batch15Tabs[75] = true := by decide +kernel
theorem batch15Stage76 : batchTest batch15 76 batch15Tabs[76] = true := by decide +kernel
theorem batch15Stage77 : batchTest batch15 77 batch15Tabs[77] = true := by decide +kernel
theorem batch15Stage78 : batchTest batch15 78 batch15Tabs[78] = true := by decide +kernel
theorem batch15Stage79 : batchTest batch15 79 batch15Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
