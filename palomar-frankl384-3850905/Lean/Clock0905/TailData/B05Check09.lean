module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage72 : batchTest batch5 72 batch5Tabs[72] = true := by decide +kernel
theorem batch5Stage73 : batchTest batch5 73 batch5Tabs[73] = true := by decide +kernel
theorem batch5Stage74 : batchTest batch5 74 batch5Tabs[74] = true := by decide +kernel
theorem batch5Stage75 : batchTest batch5 75 batch5Tabs[75] = true := by decide +kernel
theorem batch5Stage76 : batchTest batch5 76 batch5Tabs[76] = true := by decide +kernel
theorem batch5Stage77 : batchTest batch5 77 batch5Tabs[77] = true := by decide +kernel
theorem batch5Stage78 : batchTest batch5 78 batch5Tabs[78] = true := by decide +kernel
theorem batch5Stage79 : batchTest batch5 79 batch5Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
