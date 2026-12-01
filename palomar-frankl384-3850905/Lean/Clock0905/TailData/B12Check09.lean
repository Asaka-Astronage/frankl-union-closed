module

public import Clock0905.TailData.B12Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch12Stage72 : batchTest batch12 72 batch12Tabs[72] = true := by decide +kernel
theorem batch12Stage73 : batchTest batch12 73 batch12Tabs[73] = true := by decide +kernel
theorem batch12Stage74 : batchTest batch12 74 batch12Tabs[74] = true := by decide +kernel
theorem batch12Stage75 : batchTest batch12 75 batch12Tabs[75] = true := by decide +kernel
theorem batch12Stage76 : batchTest batch12 76 batch12Tabs[76] = true := by decide +kernel
theorem batch12Stage77 : batchTest batch12 77 batch12Tabs[77] = true := by decide +kernel
theorem batch12Stage78 : batchTest batch12 78 batch12Tabs[78] = true := by decide +kernel
theorem batch12Stage79 : batchTest batch12 79 batch12Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
