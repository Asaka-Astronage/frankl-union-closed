module

public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch30Stage72 : batchTest batch30 72 batch30Tabs[72] = true := by decide +kernel
theorem batch30Stage73 : batchTest batch30 73 batch30Tabs[73] = true := by decide +kernel
theorem batch30Stage74 : batchTest batch30 74 batch30Tabs[74] = true := by decide +kernel
theorem batch30Stage75 : batchTest batch30 75 batch30Tabs[75] = true := by decide +kernel
theorem batch30Stage76 : batchTest batch30 76 batch30Tabs[76] = true := by decide +kernel
theorem batch30Stage77 : batchTest batch30 77 batch30Tabs[77] = true := by decide +kernel
theorem batch30Stage78 : batchTest batch30 78 batch30Tabs[78] = true := by decide +kernel
theorem batch30Stage79 : batchTest batch30 79 batch30Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
