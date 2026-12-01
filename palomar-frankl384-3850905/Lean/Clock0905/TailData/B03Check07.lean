module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage56 : batchTest batch3 56 batch3Tabs[56] = true := by decide +kernel
theorem batch3Stage57 : batchTest batch3 57 batch3Tabs[57] = true := by decide +kernel
theorem batch3Stage58 : batchTest batch3 58 batch3Tabs[58] = true := by decide +kernel
theorem batch3Stage59 : batchTest batch3 59 batch3Tabs[59] = true := by decide +kernel
theorem batch3Stage60 : batchTest batch3 60 batch3Tabs[60] = true := by decide +kernel
theorem batch3Stage61 : batchTest batch3 61 batch3Tabs[61] = true := by decide +kernel
theorem batch3Stage62 : batchTest batch3 62 batch3Tabs[62] = true := by decide +kernel
theorem batch3Stage63 : batchTest batch3 63 batch3Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
