module

public import CertData.Fast.Checks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem productRow012 : productRowOK 12=true := by decide +kernel
theorem productRow013 : productRowOK 13=true := by decide +kernel
theorem productRow014 : productRowOK 14=true := by decide +kernel
theorem productRow015 : productRowOK 15=true := by decide +kernel
theorem productRow016 : productRowOK 16=true := by decide +kernel
theorem productRow017 : productRowOK 17=true := by decide +kernel
theorem productRow018 : productRowOK 18=true := by decide +kernel
theorem productRow019 : productRowOK 19=true := by decide +kernel
theorem productRow020 : productRowOK 20=true := by decide +kernel
theorem productRow021 : productRowOK 21=true := by decide +kernel
theorem productRow022 : productRowOK 22=true := by decide +kernel
theorem productRow023 : productRowOK 23=true := by decide +kernel

end Frankl.Certificate.Data.Fast
