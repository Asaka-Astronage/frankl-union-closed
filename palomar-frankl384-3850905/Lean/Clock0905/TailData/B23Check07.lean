module

public import Clock0905.TailData.B23Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch23Stage56 : batchTest batch23 56 batch23Tabs[56] = true := by decide +kernel
theorem batch23Stage57 : batchTest batch23 57 batch23Tabs[57] = true := by decide +kernel
theorem batch23Stage58 : batchTest batch23 58 batch23Tabs[58] = true := by decide +kernel
theorem batch23Stage59 : batchTest batch23 59 batch23Tabs[59] = true := by decide +kernel
theorem batch23Stage60 : batchTest batch23 60 batch23Tabs[60] = true := by decide +kernel
theorem batch23Stage61 : batchTest batch23 61 batch23Tabs[61] = true := by decide +kernel
theorem batch23Stage62 : batchTest batch23 62 batch23Tabs[62] = true := by decide +kernel
theorem batch23Stage63 : batchTest batch23 63 batch23Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
