module

public import CertData.Fast.Checks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem productRow036 : productRowOK 36=true := by decide +kernel
theorem productRow037 : productRowOK 37=true := by decide +kernel
theorem productRow038 : productRowOK 38=true := by decide +kernel
theorem productRow039 : productRowOK 39=true := by decide +kernel
theorem productRow040 : productRowOK 40=true := by decide +kernel
theorem productRow041 : productRowOK 41=true := by decide +kernel
theorem productRow042 : productRowOK 42=true := by decide +kernel
theorem productRow043 : productRowOK 43=true := by decide +kernel
theorem productRow044 : productRowOK 44=true := by decide +kernel
theorem productRow045 : productRowOK 45=true := by decide +kernel
theorem productRow046 : productRowOK 46=true := by decide +kernel
theorem productRow047 : productRowOK 47=true := by decide +kernel

end Frankl.Certificate.Data.Fast
