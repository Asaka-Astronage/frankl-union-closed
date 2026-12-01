module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage72 : batchTest batch16 72 batch16Tabs[72] = true := by decide +kernel
theorem batch16Stage73 : batchTest batch16 73 batch16Tabs[73] = true := by decide +kernel
theorem batch16Stage74 : batchTest batch16 74 batch16Tabs[74] = true := by decide +kernel
theorem batch16Stage75 : batchTest batch16 75 batch16Tabs[75] = true := by decide +kernel
theorem batch16Stage76 : batchTest batch16 76 batch16Tabs[76] = true := by decide +kernel
theorem batch16Stage77 : batchTest batch16 77 batch16Tabs[77] = true := by decide +kernel
theorem batch16Stage78 : batchTest batch16 78 batch16Tabs[78] = true := by decide +kernel
theorem batch16Stage79 : batchTest batch16 79 batch16Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
