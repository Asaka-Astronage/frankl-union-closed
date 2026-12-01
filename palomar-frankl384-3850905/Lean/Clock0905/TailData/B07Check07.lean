module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage56 : batchTest batch7 56 batch7Tabs[56] = true := by decide +kernel
theorem batch7Stage57 : batchTest batch7 57 batch7Tabs[57] = true := by decide +kernel
theorem batch7Stage58 : batchTest batch7 58 batch7Tabs[58] = true := by decide +kernel
theorem batch7Stage59 : batchTest batch7 59 batch7Tabs[59] = true := by decide +kernel
theorem batch7Stage60 : batchTest batch7 60 batch7Tabs[60] = true := by decide +kernel
theorem batch7Stage61 : batchTest batch7 61 batch7Tabs[61] = true := by decide +kernel
theorem batch7Stage62 : batchTest batch7 62 batch7Tabs[62] = true := by decide +kernel
theorem batch7Stage63 : batchTest batch7 63 batch7Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
