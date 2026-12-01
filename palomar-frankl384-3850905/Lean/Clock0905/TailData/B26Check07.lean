module

public import Clock0905.TailData.B26Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch26Stage56 : batchTest batch26 56 batch26Tabs[56] = true := by decide +kernel
theorem batch26Stage57 : batchTest batch26 57 batch26Tabs[57] = true := by decide +kernel
theorem batch26Stage58 : batchTest batch26 58 batch26Tabs[58] = true := by decide +kernel
theorem batch26Stage59 : batchTest batch26 59 batch26Tabs[59] = true := by decide +kernel
theorem batch26Stage60 : batchTest batch26 60 batch26Tabs[60] = true := by decide +kernel
theorem batch26Stage61 : batchTest batch26 61 batch26Tabs[61] = true := by decide +kernel
theorem batch26Stage62 : batchTest batch26 62 batch26Tabs[62] = true := by decide +kernel
theorem batch26Stage63 : batchTest batch26 63 batch26Tabs[63] = true := by decide +kernel

end Frankl.Clock0905.Data
