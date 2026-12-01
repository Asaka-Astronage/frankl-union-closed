module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage56 : batchTest batch11 56 batch11Tabs[56] = true := by decide +kernel
theorem batch11Stage57 : batchTest batch11 57 batch11Tabs[57] = true := by decide +kernel
theorem batch11Stage58 : batchTest batch11 58 batch11Tabs[58] = true := by decide +kernel
theorem batch11Stage59 : batchTest batch11 59 batch11Tabs[59] = true := by decide +kernel
theorem batch11Stage60 : batchTest batch11 60 batch11Tabs[60] = true := by decide +kernel
theorem batch11Stage61 : batchTest batch11 61 batch11Tabs[61] = true := by decide +kernel
theorem batch11Stage62 : batchTest batch11 62 batch11Tabs[62] = true := by decide +kernel
theorem batch11Stage63 : batchTest batch11 63 batch11Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
