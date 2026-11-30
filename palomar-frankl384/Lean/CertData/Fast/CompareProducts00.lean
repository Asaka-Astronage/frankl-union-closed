module

public import CertData.Fast.Checks

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem productRow000 : productRowOK 0=true := by decide +kernel
theorem productRow001 : productRowOK 1=true := by decide +kernel
theorem productRow002 : productRowOK 2=true := by decide +kernel
theorem productRow003 : productRowOK 3=true := by decide +kernel
theorem productRow004 : productRowOK 4=true := by decide +kernel
theorem productRow005 : productRowOK 5=true := by decide +kernel
theorem productRow006 : productRowOK 6=true := by decide +kernel
theorem productRow007 : productRowOK 7=true := by decide +kernel
theorem productRow008 : productRowOK 8=true := by decide +kernel
theorem productRow009 : productRowOK 9=true := by decide +kernel
theorem productRow010 : productRowOK 10=true := by decide +kernel
theorem productRow011 : productRowOK 11=true := by decide +kernel

end Frankl.Certificate.Data.Fast
