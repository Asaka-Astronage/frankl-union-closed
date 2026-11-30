module

public import CertData.Fast.Checks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem productRow060 : productRowOK 60=true := by decide +kernel
theorem productRow061 : productRowOK 61=true := by decide +kernel
theorem productRow062 : productRowOK 62=true := by decide +kernel
theorem productRow063 : productRowOK 63=true := by decide +kernel
theorem productRow064 : productRowOK 64=true := by decide +kernel
theorem productRow065 : productRowOK 65=true := by decide +kernel
theorem productRow066 : productRowOK 66=true := by decide +kernel
theorem productRow067 : productRowOK 67=true := by decide +kernel
theorem productRow068 : productRowOK 68=true := by decide +kernel
theorem productRow069 : productRowOK 69=true := by decide +kernel
theorem productRow070 : productRowOK 70=true := by decide +kernel
theorem productRow071 : productRowOK 71=true := by decide +kernel

end Frankl.Certificate.Data.Fast
