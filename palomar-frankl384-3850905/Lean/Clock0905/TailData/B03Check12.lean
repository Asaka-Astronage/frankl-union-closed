module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage96 : batchTest batch3 96 batch3Tabs[96] = true := by decide +kernel
theorem batch3Stage97 : batchTest batch3 97 batch3Tabs[97] = true := by decide +kernel
theorem batch3Stage98 : batchTest batch3 98 batch3Tabs[98] = true := by decide +kernel
theorem batch3Stage99 : batchTest batch3 99 batch3Tabs[99] = true := by decide +kernel
theorem batch3Stage100 : batchTest batch3 100 batch3Tabs[100] = true := by decide +kernel
theorem batch3Stage101 : batchTest batch3 101 batch3Tabs[101] = true := by decide +kernel
theorem batch3Stage102 : batchTest batch3 102 batch3Tabs[102] = true := by decide +kernel
theorem batch3Stage103 : batchTest batch3 103 batch3Tabs[103] = true := by decide +kernel

end Frankl.Clock0905.Data
