module

public import Clock0905.TailData.B01Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch1Stage56 : batchTest batch1 56 batch1Tabs[56] = true := by decide +kernel
theorem batch1Stage57 : batchTest batch1 57 batch1Tabs[57] = true := by decide +kernel
theorem batch1Stage58 : batchTest batch1 58 batch1Tabs[58] = true := by decide +kernel
theorem batch1Stage59 : batchTest batch1 59 batch1Tabs[59] = true := by decide +kernel
theorem batch1Stage60 : batchTest batch1 60 batch1Tabs[60] = true := by decide +kernel
theorem batch1Stage61 : batchTest batch1 61 batch1Tabs[61] = true := by decide +kernel
theorem batch1Stage62 : batchTest batch1 62 batch1Tabs[62] = true := by decide +kernel
theorem batch1Stage63 : batchTest batch1 63 batch1Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
