module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage72 : batchTest batch19 72 batch19Tabs[72] = true := by decide +kernel
theorem batch19Stage73 : batchTest batch19 73 batch19Tabs[73] = true := by decide +kernel
theorem batch19Stage74 : batchTest batch19 74 batch19Tabs[74] = true := by decide +kernel
theorem batch19Stage75 : batchTest batch19 75 batch19Tabs[75] = true := by decide +kernel
theorem batch19Stage76 : batchTest batch19 76 batch19Tabs[76] = true := by decide +kernel
theorem batch19Stage77 : batchTest batch19 77 batch19Tabs[77] = true := by decide +kernel
theorem batch19Stage78 : batchTest batch19 78 batch19Tabs[78] = true := by decide +kernel
theorem batch19Stage79 : batchTest batch19 79 batch19Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
