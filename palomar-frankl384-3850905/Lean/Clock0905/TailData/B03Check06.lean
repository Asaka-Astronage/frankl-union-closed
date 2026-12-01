module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage48 : batchTest batch3 48 batch3Tabs[48] = true := by decide +kernel
theorem batch3Stage49 : batchTest batch3 49 batch3Tabs[49] = true := by decide +kernel
theorem batch3Stage50 : batchTest batch3 50 batch3Tabs[50] = true := by decide +kernel
theorem batch3Stage51 : batchTest batch3 51 batch3Tabs[51] = true := by decide +kernel
theorem batch3Stage52 : batchTest batch3 52 batch3Tabs[52] = true := by decide +kernel
theorem batch3Stage53 : batchTest batch3 53 batch3Tabs[53] = true := by decide +kernel
theorem batch3Stage54 : batchTest batch3 54 batch3Tabs[54] = true := by decide +kernel
theorem batch3Stage55 : batchTest batch3 55 batch3Tabs[55] = true := by decide +kernel

end Frankl.Clock0905.Data
