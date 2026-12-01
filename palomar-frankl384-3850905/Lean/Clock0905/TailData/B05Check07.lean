module

public import Clock0905.TailData.B05Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch5Stage56 : batchTest batch5 56 batch5Tabs[56] = true := by decide +kernel
theorem batch5Stage57 : batchTest batch5 57 batch5Tabs[57] = true := by decide +kernel
theorem batch5Stage58 : batchTest batch5 58 batch5Tabs[58] = true := by decide +kernel
theorem batch5Stage59 : batchTest batch5 59 batch5Tabs[59] = true := by decide +kernel
theorem batch5Stage60 : batchTest batch5 60 batch5Tabs[60] = true := by decide +kernel
theorem batch5Stage61 : batchTest batch5 61 batch5Tabs[61] = true := by decide +kernel
theorem batch5Stage62 : batchTest batch5 62 batch5Tabs[62] = true := by decide +kernel
theorem batch5Stage63 : batchTest batch5 63 batch5Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
