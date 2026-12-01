module

public import Clock0905.TailData.B19Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch19Stage56 : batchTest batch19 56 batch19Tabs[56] = true := by decide +kernel
theorem batch19Stage57 : batchTest batch19 57 batch19Tabs[57] = true := by decide +kernel
theorem batch19Stage58 : batchTest batch19 58 batch19Tabs[58] = true := by decide +kernel
theorem batch19Stage59 : batchTest batch19 59 batch19Tabs[59] = true := by decide +kernel
theorem batch19Stage60 : batchTest batch19 60 batch19Tabs[60] = true := by decide +kernel
theorem batch19Stage61 : batchTest batch19 61 batch19Tabs[61] = true := by decide +kernel
theorem batch19Stage62 : batchTest batch19 62 batch19Tabs[62] = true := by decide +kernel
theorem batch19Stage63 : batchTest batch19 63 batch19Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
