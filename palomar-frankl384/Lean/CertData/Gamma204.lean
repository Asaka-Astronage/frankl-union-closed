module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma204Ids : List ℕ := [20,21,22]
private theorem gamma204At020 : (gammaTest 2) 20 = true := by decide +kernel
private theorem gamma204At021 : (gammaTest 2) 21 = true := by decide +kernel
private theorem gamma204At022 : (gammaTest 2) 22 = true := by decide +kernel
theorem gamma204Pass : gamma204Ids.all (gammaTest 2) = true := by
  simp only [gamma204Ids,List.all_cons,List.all_nil,gamma204At020,gamma204At021,gamma204At022,Bool.and_self]

end Frankl.Certificate.Data
