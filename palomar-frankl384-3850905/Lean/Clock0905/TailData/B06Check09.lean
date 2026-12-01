module

public import Clock0905.TailData.B06Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch6Stage72 : batchTest batch6 72 batch6Tabs[72] = true := by decide +kernel
theorem batch6Stage73 : batchTest batch6 73 batch6Tabs[73] = true := by decide +kernel
theorem batch6Stage74 : batchTest batch6 74 batch6Tabs[74] = true := by decide +kernel
theorem batch6Stage75 : batchTest batch6 75 batch6Tabs[75] = true := by decide +kernel
theorem batch6Stage76 : batchTest batch6 76 batch6Tabs[76] = true := by decide +kernel
theorem batch6Stage77 : batchTest batch6 77 batch6Tabs[77] = true := by decide +kernel
theorem batch6Stage78 : batchTest batch6 78 batch6Tabs[78] = true := by decide +kernel
theorem batch6Stage79 : batchTest batch6 79 batch6Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
