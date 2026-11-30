module

public import CertData.Fast.Checks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem productRow096 : productRowOK 96=true := by decide +kernel
theorem productRow097 : productRowOK 97=true := by decide +kernel
theorem productRow098 : productRowOK 98=true := by decide +kernel
theorem productRow099 : productRowOK 99=true := by decide +kernel
theorem productRow100 : productRowOK 100=true := by decide +kernel
theorem productRow101 : productRowOK 101=true := by decide +kernel
theorem productRow102 : productRowOK 102=true := by decide +kernel
theorem productRow103 : productRowOK 103=true := by decide +kernel
theorem productRow104 : productRowOK 104=true := by decide +kernel
theorem productRow105 : productRowOK 105=true := by decide +kernel
theorem productRow106 : productRowOK 106=true := by decide +kernel
theorem productRow107 : productRowOK 107=true := by decide +kernel

end Frankl.Certificate.Data.Fast
