module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage0 : batchTest batch12 0 batch12Tabs[0] = true := by decide +kernel
theorem batch12Stage1 : batchTest batch12 1 batch12Tabs[1] = true := by decide +kernel
theorem batch12Stage2 : batchTest batch12 2 batch12Tabs[2] = true := by decide +kernel
theorem batch12Stage3 : batchTest batch12 3 batch12Tabs[3] = true := by decide +kernel
theorem batch12Stage4 : batchTest batch12 4 batch12Tabs[4] = true := by decide +kernel
theorem batch12Stage5 : batchTest batch12 5 batch12Tabs[5] = true := by decide +kernel
theorem batch12Stage6 : batchTest batch12 6 batch12Tabs[6] = true := by decide +kernel
theorem batch12Stage7 : batchTest batch12 7 batch12Tabs[7] = true := by decide +kernel

end Frankl.Clock0905.Data
