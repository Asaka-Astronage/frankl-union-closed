module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma100Ids : List ℕ := [0,1,2,3,4]
private theorem gamma100At000 : (gammaTest 1) 0 = true := by decide +kernel
private theorem gamma100At001 : (gammaTest 1) 1 = true := by decide +kernel
private theorem gamma100At002 : (gammaTest 1) 2 = true := by decide +kernel
private theorem gamma100At003 : (gammaTest 1) 3 = true := by decide +kernel
private theorem gamma100At004 : (gammaTest 1) 4 = true := by decide +kernel
theorem gamma100Pass : gamma100Ids.all (gammaTest 1) = true := by
  simp only [gamma100Ids,List.all_cons,List.all_nil,gamma100At000,gamma100At001,gamma100At002,gamma100At003,gamma100At004,Bool.and_self]

end Frankl.Certificate.Data
