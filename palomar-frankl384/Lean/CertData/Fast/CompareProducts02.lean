module

public import CertData.Fast.Checks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem productRow024 : productRowOK 24=true := by decide +kernel
theorem productRow025 : productRowOK 25=true := by decide +kernel
theorem productRow026 : productRowOK 26=true := by decide +kernel
theorem productRow027 : productRowOK 27=true := by decide +kernel
theorem productRow028 : productRowOK 28=true := by decide +kernel
theorem productRow029 : productRowOK 29=true := by decide +kernel
theorem productRow030 : productRowOK 30=true := by decide +kernel
theorem productRow031 : productRowOK 31=true := by decide +kernel
theorem productRow032 : productRowOK 32=true := by decide +kernel
theorem productRow033 : productRowOK 33=true := by decide +kernel
theorem productRow034 : productRowOK 34=true := by decide +kernel
theorem productRow035 : productRowOK 35=true := by decide +kernel

end Frankl.Certificate.Data.Fast
