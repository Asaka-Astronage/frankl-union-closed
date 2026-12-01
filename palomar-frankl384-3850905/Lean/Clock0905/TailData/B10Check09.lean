module

public import Clock0905.TailData.B10Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch10Stage72 : batchTest batch10 72 batch10Tabs[72] = true := by decide +kernel
theorem batch10Stage73 : batchTest batch10 73 batch10Tabs[73] = true := by decide +kernel
theorem batch10Stage74 : batchTest batch10 74 batch10Tabs[74] = true := by decide +kernel
theorem batch10Stage75 : batchTest batch10 75 batch10Tabs[75] = true := by decide +kernel
theorem batch10Stage76 : batchTest batch10 76 batch10Tabs[76] = true := by decide +kernel
theorem batch10Stage77 : batchTest batch10 77 batch10Tabs[77] = true := by decide +kernel
theorem batch10Stage78 : batchTest batch10 78 batch10Tabs[78] = true := by decide +kernel
theorem batch10Stage79 : batchTest batch10 79 batch10Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
