module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma101Ids : List ℕ := [5,6,7,8,9]
private theorem gamma101At005 : (gammaTest 1) 5 = true := by decide +kernel
private theorem gamma101At006 : (gammaTest 1) 6 = true := by decide +kernel
private theorem gamma101At007 : (gammaTest 1) 7 = true := by decide +kernel
private theorem gamma101At008 : (gammaTest 1) 8 = true := by decide +kernel
private theorem gamma101At009 : (gammaTest 1) 9 = true := by decide +kernel
theorem gamma101Pass : gamma101Ids.all (gammaTest 1) = true := by
  simp only [gamma101Ids,List.all_cons,List.all_nil,gamma101At005,gamma101At006,gamma101At007,gamma101At008,gamma101At009,Bool.and_self]

end Frankl.Certificate.Data
