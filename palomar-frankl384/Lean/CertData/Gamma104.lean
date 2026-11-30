module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma104Ids : List ℕ := [20,21,22]
private theorem gamma104At020 : (gammaTest 1) 20 = true := by decide +kernel
private theorem gamma104At021 : (gammaTest 1) 21 = true := by decide +kernel
private theorem gamma104At022 : (gammaTest 1) 22 = true := by decide +kernel
theorem gamma104Pass : gamma104Ids.all (gammaTest 1) = true := by
  simp only [gamma104Ids,List.all_cons,List.all_nil,gamma104At020,gamma104At021,gamma104At022,Bool.and_self]

end Frankl.Certificate.Data
