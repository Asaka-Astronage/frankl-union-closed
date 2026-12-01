module

public import Clock0905.TailData.B28Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch28Stage56 : batchTest batch28 56 batch28Tabs[56] = true := by decide +kernel
theorem batch28Stage57 : batchTest batch28 57 batch28Tabs[57] = true := by decide +kernel
theorem batch28Stage58 : batchTest batch28 58 batch28Tabs[58] = true := by decide +kernel
theorem batch28Stage59 : batchTest batch28 59 batch28Tabs[59] = true := by decide +kernel
theorem batch28Stage60 : batchTest batch28 60 batch28Tabs[60] = true := by decide +kernel
theorem batch28Stage61 : batchTest batch28 61 batch28Tabs[61] = true := by decide +kernel
theorem batch28Stage62 : batchTest batch28 62 batch28Tabs[62] = true := by decide +kernel
theorem batch28Stage63 : batchTest batch28 63 batch28Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
