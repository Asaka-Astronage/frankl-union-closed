module

public import Clock0905.TailData.B13Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch13Stage48 : batchTest batch13 48 batch13Tabs[48] = true := by decide +kernel
theorem batch13Stage49 : batchTest batch13 49 batch13Tabs[49] = true := by decide +kernel
theorem batch13Stage50 : batchTest batch13 50 batch13Tabs[50] = true := by decide +kernel
theorem batch13Stage51 : batchTest batch13 51 batch13Tabs[51] = true := by decide +kernel
theorem batch13Stage52 : batchTest batch13 52 batch13Tabs[52] = true := by decide +kernel
theorem batch13Stage53 : batchTest batch13 53 batch13Tabs[53] = true := by decide +kernel
theorem batch13Stage54 : batchTest batch13 54 batch13Tabs[54] = true := by decide +kernel
theorem batch13Stage55 : batchTest batch13 55 batch13Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
