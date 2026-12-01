module

public import Clock0905.TailData.B15Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch15Stage56 : batchTest batch15 56 batch15Tabs[56] = true := by decide +kernel
theorem batch15Stage57 : batchTest batch15 57 batch15Tabs[57] = true := by decide +kernel
theorem batch15Stage58 : batchTest batch15 58 batch15Tabs[58] = true := by decide +kernel
theorem batch15Stage59 : batchTest batch15 59 batch15Tabs[59] = true := by decide +kernel
theorem batch15Stage60 : batchTest batch15 60 batch15Tabs[60] = true := by decide +kernel
theorem batch15Stage61 : batchTest batch15 61 batch15Tabs[61] = true := by decide +kernel
theorem batch15Stage62 : batchTest batch15 62 batch15Tabs[62] = true := by decide +kernel
theorem batch15Stage63 : batchTest batch15 63 batch15Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
