module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage56 : batchTest batch27 56 batch27Tabs[56] = true := by decide +kernel
theorem batch27Stage57 : batchTest batch27 57 batch27Tabs[57] = true := by decide +kernel
theorem batch27Stage58 : batchTest batch27 58 batch27Tabs[58] = true := by decide +kernel
theorem batch27Stage59 : batchTest batch27 59 batch27Tabs[59] = true := by decide +kernel
theorem batch27Stage60 : batchTest batch27 60 batch27Tabs[60] = true := by decide +kernel
theorem batch27Stage61 : batchTest batch27 61 batch27Tabs[61] = true := by decide +kernel
theorem batch27Stage62 : batchTest batch27 62 batch27Tabs[62] = true := by decide +kernel
theorem batch27Stage63 : batchTest batch27 63 batch27Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
