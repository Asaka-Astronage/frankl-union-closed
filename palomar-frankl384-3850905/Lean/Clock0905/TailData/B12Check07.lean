module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage56 : batchTest batch12 56 batch12Tabs[56] = true := by decide +kernel
theorem batch12Stage57 : batchTest batch12 57 batch12Tabs[57] = true := by decide +kernel
theorem batch12Stage58 : batchTest batch12 58 batch12Tabs[58] = true := by decide +kernel
theorem batch12Stage59 : batchTest batch12 59 batch12Tabs[59] = true := by decide +kernel
theorem batch12Stage60 : batchTest batch12 60 batch12Tabs[60] = true := by decide +kernel
theorem batch12Stage61 : batchTest batch12 61 batch12Tabs[61] = true := by decide +kernel
theorem batch12Stage62 : batchTest batch12 62 batch12Tabs[62] = true := by decide +kernel
theorem batch12Stage63 : batchTest batch12 63 batch12Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
