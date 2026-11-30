module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma102Ids : List ℕ := [10,11,12,13,14]
private theorem gamma102At010 : (gammaTest 1) 10 = true := by decide +kernel
private theorem gamma102At011 : (gammaTest 1) 11 = true := by decide +kernel
private theorem gamma102At012 : (gammaTest 1) 12 = true := by decide +kernel
private theorem gamma102At013 : (gammaTest 1) 13 = true := by decide +kernel
private theorem gamma102At014 : (gammaTest 1) 14 = true := by decide +kernel
theorem gamma102Pass : gamma102Ids.all (gammaTest 1) = true := by
  simp only [gamma102Ids,List.all_cons,List.all_nil,gamma102At010,gamma102At011,gamma102At012,gamma102At013,gamma102At014,Bool.and_self]

end Frankl.Certificate.Data
