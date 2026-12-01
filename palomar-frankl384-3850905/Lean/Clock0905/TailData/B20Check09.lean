module

public import Clock0905.TailData.B20Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch20Stage72 : batchTest batch20 72 batch20Tabs[72] = true := by decide +kernel
theorem batch20Stage73 : batchTest batch20 73 batch20Tabs[73] = true := by decide +kernel
theorem batch20Stage74 : batchTest batch20 74 batch20Tabs[74] = true := by decide +kernel
theorem batch20Stage75 : batchTest batch20 75 batch20Tabs[75] = true := by decide +kernel
theorem batch20Stage76 : batchTest batch20 76 batch20Tabs[76] = true := by decide +kernel
theorem batch20Stage77 : batchTest batch20 77 batch20Tabs[77] = true := by decide +kernel
theorem batch20Stage78 : batchTest batch20 78 batch20Tabs[78] = true := by decide +kernel
theorem batch20Stage79 : batchTest batch20 79 batch20Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
