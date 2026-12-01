module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage0 : batchTest batch3 0 batch3Tabs[0] = true := by decide +kernel
theorem batch3Stage1 : batchTest batch3 1 batch3Tabs[1] = true := by decide +kernel
theorem batch3Stage2 : batchTest batch3 2 batch3Tabs[2] = true := by decide +kernel
theorem batch3Stage3 : batchTest batch3 3 batch3Tabs[3] = true := by decide +kernel
theorem batch3Stage4 : batchTest batch3 4 batch3Tabs[4] = true := by decide +kernel
theorem batch3Stage5 : batchTest batch3 5 batch3Tabs[5] = true := by decide +kernel
theorem batch3Stage6 : batchTest batch3 6 batch3Tabs[6] = true := by decide +kernel
theorem batch3Stage7 : batchTest batch3 7 batch3Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
