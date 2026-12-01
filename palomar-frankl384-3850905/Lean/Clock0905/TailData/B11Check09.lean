module

public import Clock0905.TailData.B11Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem batch11Stage72 : batchTest batch11 72 batch11Tabs[72] = true := by decide +kernel
theorem batch11Stage73 : batchTest batch11 73 batch11Tabs[73] = true := by decide +kernel
theorem batch11Stage74 : batchTest batch11 74 batch11Tabs[74] = true := by decide +kernel
theorem batch11Stage75 : batchTest batch11 75 batch11Tabs[75] = true := by decide +kernel
theorem batch11Stage76 : batchTest batch11 76 batch11Tabs[76] = true := by decide +kernel
theorem batch11Stage77 : batchTest batch11 77 batch11Tabs[77] = true := by decide +kernel
theorem batch11Stage78 : batchTest batch11 78 batch11Tabs[78] = true := by decide +kernel
theorem batch11Stage79 : batchTest batch11 79 batch11Tabs[79] = true := by decide +kernel

end Frankl.Clock0905.Data
