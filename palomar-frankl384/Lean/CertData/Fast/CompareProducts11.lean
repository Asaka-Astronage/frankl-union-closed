module

public import CertData.Fast.Checks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem productRow132 : productRowOK 132=true := by decide +kernel
theorem productRow133 : productRowOK 133=true := by decide +kernel
theorem productRow134 : productRowOK 134=true := by decide +kernel
theorem productRow135 : productRowOK 135=true := by decide +kernel
theorem productRow136 : productRowOK 136=true := by decide +kernel
theorem productRow137 : productRowOK 137=true := by decide +kernel
theorem productRow138 : productRowOK 138=true := by decide +kernel
theorem productRow139 : productRowOK 139=true := by decide +kernel
theorem productRow140 : productRowOK 140=true := by decide +kernel

end Frankl.Certificate.Data.Fast
