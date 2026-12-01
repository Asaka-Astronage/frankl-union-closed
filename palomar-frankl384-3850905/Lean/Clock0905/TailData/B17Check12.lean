module

public import Clock0905.TailData.B17Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch17Stage96 : batchTest batch17 96 batch17Tabs[96] = true := by decide +kernel
theorem batch17Stage97 : batchTest batch17 97 batch17Tabs[97] = true := by decide +kernel
theorem batch17Stage98 : batchTest batch17 98 batch17Tabs[98] = true := by decide +kernel
theorem batch17Stage99 : batchTest batch17 99 batch17Tabs[99] = true := by decide +kernel
theorem batch17Stage100 : batchTest batch17 100 batch17Tabs[100] = true := by decide +kernel
theorem batch17Stage101 : batchTest batch17 101 batch17Tabs[101] = true := by decide +kernel
theorem batch17Stage102 : batchTest batch17 102 batch17Tabs[102] = true := by decide +kernel
theorem batch17Stage103 : batchTest batch17 103 batch17Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
