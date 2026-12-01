module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage72 : batchTest batch14 72 batch14Tabs[72] = true := by decide +kernel
theorem batch14Stage73 : batchTest batch14 73 batch14Tabs[73] = true := by decide +kernel
theorem batch14Stage74 : batchTest batch14 74 batch14Tabs[74] = true := by decide +kernel
theorem batch14Stage75 : batchTest batch14 75 batch14Tabs[75] = true := by decide +kernel
theorem batch14Stage76 : batchTest batch14 76 batch14Tabs[76] = true := by decide +kernel
theorem batch14Stage77 : batchTest batch14 77 batch14Tabs[77] = true := by decide +kernel
theorem batch14Stage78 : batchTest batch14 78 batch14Tabs[78] = true := by decide +kernel
theorem batch14Stage79 : batchTest batch14 79 batch14Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
