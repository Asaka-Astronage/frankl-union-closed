module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma202Ids : List ℕ := [10,11,12,13,14]
private theorem gamma202At010 : (gammaTest 2) 10 = true := by decide +kernel
private theorem gamma202At011 : (gammaTest 2) 11 = true := by decide +kernel
private theorem gamma202At012 : (gammaTest 2) 12 = true := by decide +kernel
private theorem gamma202At013 : (gammaTest 2) 13 = true := by decide +kernel
private theorem gamma202At014 : (gammaTest 2) 14 = true := by decide +kernel
theorem gamma202Pass : gamma202Ids.all (gammaTest 2) = true := by
  simp only [gamma202Ids,List.all_cons,List.all_nil,gamma202At010,gamma202At011,gamma202At012,gamma202At013,gamma202At014,Bool.and_self]

end Frankl.Certificate.Data
