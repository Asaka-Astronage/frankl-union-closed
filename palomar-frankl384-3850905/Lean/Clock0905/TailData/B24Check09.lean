module

public import Clock0905.TailData.B24Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch24Stage72 : batchTest batch24 72 batch24Tabs[72] = true := by decide +kernel
theorem batch24Stage73 : batchTest batch24 73 batch24Tabs[73] = true := by decide +kernel
theorem batch24Stage74 : batchTest batch24 74 batch24Tabs[74] = true := by decide +kernel
theorem batch24Stage75 : batchTest batch24 75 batch24Tabs[75] = true := by decide +kernel
theorem batch24Stage76 : batchTest batch24 76 batch24Tabs[76] = true := by decide +kernel
theorem batch24Stage77 : batchTest batch24 77 batch24Tabs[77] = true := by decide +kernel
theorem batch24Stage78 : batchTest batch24 78 batch24Tabs[78] = true := by decide +kernel
theorem batch24Stage79 : batchTest batch24 79 batch24Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
