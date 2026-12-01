module

public import Clock0905.TailData.B07Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch7Stage96 : batchTest batch7 96 batch7Tabs[96] = true := by decide +kernel
theorem batch7Stage97 : batchTest batch7 97 batch7Tabs[97] = true := by decide +kernel
theorem batch7Stage98 : batchTest batch7 98 batch7Tabs[98] = true := by decide +kernel
theorem batch7Stage99 : batchTest batch7 99 batch7Tabs[99] = true := by decide +kernel
theorem batch7Stage100 : batchTest batch7 100 batch7Tabs[100] = true := by decide +kernel
theorem batch7Stage101 : batchTest batch7 101 batch7Tabs[101] = true := by decide +kernel
theorem batch7Stage102 : batchTest batch7 102 batch7Tabs[102] = true := by decide +kernel
theorem batch7Stage103 : batchTest batch7 103 batch7Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
