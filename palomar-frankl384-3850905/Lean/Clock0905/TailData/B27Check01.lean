module

public import Clock0905.TailData.B27Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch27Stage8 : batchTest batch27 8 batch27Tabs[8] = true := by decide +kernel
theorem batch27Stage9 : batchTest batch27 9 batch27Tabs[9] = true := by decide +kernel
theorem batch27Stage10 : batchTest batch27 10 batch27Tabs[10] = true := by decide +kernel
theorem batch27Stage11 : batchTest batch27 11 batch27Tabs[11] = true := by decide +kernel
theorem batch27Stage12 : batchTest batch27 12 batch27Tabs[12] = true := by decide +kernel
theorem batch27Stage13 : batchTest batch27 13 batch27Tabs[13] = true := by decide +kernel
theorem batch27Stage14 : batchTest batch27 14 batch27Tabs[14] = true := by decide +kernel
theorem batch27Stage15 : batchTest batch27 15 batch27Tabs[15] = true := by decide +kernel

end Frankl.Clock0905.Data
