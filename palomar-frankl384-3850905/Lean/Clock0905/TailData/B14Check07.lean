module

public import Clock0905.TailData.B14Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch14Stage56 : batchTest batch14 56 batch14Tabs[56] = true := by decide +kernel
theorem batch14Stage57 : batchTest batch14 57 batch14Tabs[57] = true := by decide +kernel
theorem batch14Stage58 : batchTest batch14 58 batch14Tabs[58] = true := by decide +kernel
theorem batch14Stage59 : batchTest batch14 59 batch14Tabs[59] = true := by decide +kernel
theorem batch14Stage60 : batchTest batch14 60 batch14Tabs[60] = true := by decide +kernel
theorem batch14Stage61 : batchTest batch14 61 batch14Tabs[61] = true := by decide +kernel
theorem batch14Stage62 : batchTest batch14 62 batch14Tabs[62] = true := by decide +kernel
theorem batch14Stage63 : batchTest batch14 63 batch14Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
