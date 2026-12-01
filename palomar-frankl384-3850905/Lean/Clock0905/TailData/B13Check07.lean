module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage56 : batchTest batch13 56 batch13Tabs[56] = true := by decide +kernel
theorem batch13Stage57 : batchTest batch13 57 batch13Tabs[57] = true := by decide +kernel
theorem batch13Stage58 : batchTest batch13 58 batch13Tabs[58] = true := by decide +kernel
theorem batch13Stage59 : batchTest batch13 59 batch13Tabs[59] = true := by decide +kernel
theorem batch13Stage60 : batchTest batch13 60 batch13Tabs[60] = true := by decide +kernel
theorem batch13Stage61 : batchTest batch13 61 batch13Tabs[61] = true := by decide +kernel
theorem batch13Stage62 : batchTest batch13 62 batch13Tabs[62] = true := by decide +kernel
theorem batch13Stage63 : batchTest batch13 63 batch13Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
