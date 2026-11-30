module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma001Ids : List ℕ := [5,6,7,8,9]
private theorem gamma001At005 : (gammaTest 0) 5 = true := by decide +kernel
private theorem gamma001At006 : (gammaTest 0) 6 = true := by decide +kernel
private theorem gamma001At007 : (gammaTest 0) 7 = true := by decide +kernel
private theorem gamma001At008 : (gammaTest 0) 8 = true := by decide +kernel
private theorem gamma001At009 : (gammaTest 0) 9 = true := by decide +kernel
theorem gamma001Pass : gamma001Ids.all (gammaTest 0) = true := by
  simp only [gamma001Ids,List.all_cons,List.all_nil,gamma001At005,gamma001At006,gamma001At007,gamma001At008,gamma001At009,Bool.and_self]

end Frankl.Certificate.Data
