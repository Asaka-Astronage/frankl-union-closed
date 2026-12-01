module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage96 : batchTest batch13 96 batch13Tabs[96] = true := by decide +kernel
theorem batch13Stage97 : batchTest batch13 97 batch13Tabs[97] = true := by decide +kernel
theorem batch13Stage98 : batchTest batch13 98 batch13Tabs[98] = true := by decide +kernel
theorem batch13Stage99 : batchTest batch13 99 batch13Tabs[99] = true := by decide +kernel
theorem batch13Stage100 : batchTest batch13 100 batch13Tabs[100] = true := by decide +kernel
theorem batch13Stage101 : batchTest batch13 101 batch13Tabs[101] = true := by decide +kernel
theorem batch13Stage102 : batchTest batch13 102 batch13Tabs[102] = true := by decide +kernel
theorem batch13Stage103 : batchTest batch13 103 batch13Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
