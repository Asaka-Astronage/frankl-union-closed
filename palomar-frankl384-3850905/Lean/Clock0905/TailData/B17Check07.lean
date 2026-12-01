module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage56 : batchTest batch17 56 batch17Tabs[56] = true := by decide +kernel
theorem batch17Stage57 : batchTest batch17 57 batch17Tabs[57] = true := by decide +kernel
theorem batch17Stage58 : batchTest batch17 58 batch17Tabs[58] = true := by decide +kernel
theorem batch17Stage59 : batchTest batch17 59 batch17Tabs[59] = true := by decide +kernel
theorem batch17Stage60 : batchTest batch17 60 batch17Tabs[60] = true := by decide +kernel
theorem batch17Stage61 : batchTest batch17 61 batch17Tabs[61] = true := by decide +kernel
theorem batch17Stage62 : batchTest batch17 62 batch17Tabs[62] = true := by decide +kernel
theorem batch17Stage63 : batchTest batch17 63 batch17Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
