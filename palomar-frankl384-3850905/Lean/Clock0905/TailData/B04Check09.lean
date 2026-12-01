module

public import Clock0905.TailData.B04Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch4Stage72 : batchTest batch4 72 batch4Tabs[72] = true := by decide +kernel
theorem batch4Stage73 : batchTest batch4 73 batch4Tabs[73] = true := by decide +kernel
theorem batch4Stage74 : batchTest batch4 74 batch4Tabs[74] = true := by decide +kernel
theorem batch4Stage75 : batchTest batch4 75 batch4Tabs[75] = true := by decide +kernel
theorem batch4Stage76 : batchTest batch4 76 batch4Tabs[76] = true := by decide +kernel
theorem batch4Stage77 : batchTest batch4 77 batch4Tabs[77] = true := by decide +kernel
theorem batch4Stage78 : batchTest batch4 78 batch4Tabs[78] = true := by decide +kernel
theorem batch4Stage79 : batchTest batch4 79 batch4Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
