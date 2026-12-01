module

public import Clock0905.TailData.B09Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch9Stage56 : batchTest batch9 56 batch9Tabs[56] = true := by decide +kernel
theorem batch9Stage57 : batchTest batch9 57 batch9Tabs[57] = true := by decide +kernel
theorem batch9Stage58 : batchTest batch9 58 batch9Tabs[58] = true := by decide +kernel
theorem batch9Stage59 : batchTest batch9 59 batch9Tabs[59] = true := by decide +kernel
theorem batch9Stage60 : batchTest batch9 60 batch9Tabs[60] = true := by decide +kernel
theorem batch9Stage61 : batchTest batch9 61 batch9Tabs[61] = true := by decide +kernel
theorem batch9Stage62 : batchTest batch9 62 batch9Tabs[62] = true := by decide +kernel
theorem batch9Stage63 : batchTest batch9 63 batch9Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
