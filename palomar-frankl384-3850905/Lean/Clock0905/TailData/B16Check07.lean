module

public import Clock0905.TailData.B16Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch16Stage56 : batchTest batch16 56 batch16Tabs[56] = true := by decide +kernel
theorem batch16Stage57 : batchTest batch16 57 batch16Tabs[57] = true := by decide +kernel
theorem batch16Stage58 : batchTest batch16 58 batch16Tabs[58] = true := by decide +kernel
theorem batch16Stage59 : batchTest batch16 59 batch16Tabs[59] = true := by decide +kernel
theorem batch16Stage60 : batchTest batch16 60 batch16Tabs[60] = true := by decide +kernel
theorem batch16Stage61 : batchTest batch16 61 batch16Tabs[61] = true := by decide +kernel
theorem batch16Stage62 : batchTest batch16 62 batch16Tabs[62] = true := by decide +kernel
theorem batch16Stage63 : batchTest batch16 63 batch16Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
