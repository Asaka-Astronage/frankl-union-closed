module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage72 : batchTest batch1 72 batch1Tabs[72] = true := by decide +kernel
theorem batch1Stage73 : batchTest batch1 73 batch1Tabs[73] = true := by decide +kernel
theorem batch1Stage74 : batchTest batch1 74 batch1Tabs[74] = true := by decide +kernel
theorem batch1Stage75 : batchTest batch1 75 batch1Tabs[75] = true := by decide +kernel
theorem batch1Stage76 : batchTest batch1 76 batch1Tabs[76] = true := by decide +kernel
theorem batch1Stage77 : batchTest batch1 77 batch1Tabs[77] = true := by decide +kernel
theorem batch1Stage78 : batchTest batch1 78 batch1Tabs[78] = true := by decide +kernel
theorem batch1Stage79 : batchTest batch1 79 batch1Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
