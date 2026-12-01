module

public import Clock0905.TailData.B03Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch3Stage72 : batchTest batch3 72 batch3Tabs[72] = true := by decide +kernel
theorem batch3Stage73 : batchTest batch3 73 batch3Tabs[73] = true := by decide +kernel
theorem batch3Stage74 : batchTest batch3 74 batch3Tabs[74] = true := by decide +kernel
theorem batch3Stage75 : batchTest batch3 75 batch3Tabs[75] = true := by decide +kernel
theorem batch3Stage76 : batchTest batch3 76 batch3Tabs[76] = true := by decide +kernel
theorem batch3Stage77 : batchTest batch3 77 batch3Tabs[77] = true := by decide +kernel
theorem batch3Stage78 : batchTest batch3 78 batch3Tabs[78] = true := by decide +kernel
theorem batch3Stage79 : batchTest batch3 79 batch3Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
