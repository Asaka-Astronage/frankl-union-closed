module

public import CertData.Fast.Checks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem productRow120 : productRowOK 120=true := by decide +kernel
theorem productRow121 : productRowOK 121=true := by decide +kernel
theorem productRow122 : productRowOK 122=true := by decide +kernel
theorem productRow123 : productRowOK 123=true := by decide +kernel
theorem productRow124 : productRowOK 124=true := by decide +kernel
theorem productRow125 : productRowOK 125=true := by decide +kernel
theorem productRow126 : productRowOK 126=true := by decide +kernel
theorem productRow127 : productRowOK 127=true := by decide +kernel
theorem productRow128 : productRowOK 128=true := by decide +kernel
theorem productRow129 : productRowOK 129=true := by decide +kernel
theorem productRow130 : productRowOK 130=true := by decide +kernel
theorem productRow131 : productRowOK 131=true := by decide +kernel

end Frankl.Certificate.Data.Fast
