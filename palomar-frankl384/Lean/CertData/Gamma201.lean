module

public import CertData.ColumnChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def gamma201Ids : List ℕ := [5,6,7,8,9]
private theorem gamma201At005 : (gammaTest 2) 5 = true := by decide +kernel
private theorem gamma201At006 : (gammaTest 2) 6 = true := by decide +kernel
private theorem gamma201At007 : (gammaTest 2) 7 = true := by decide +kernel
private theorem gamma201At008 : (gammaTest 2) 8 = true := by decide +kernel
private theorem gamma201At009 : (gammaTest 2) 9 = true := by decide +kernel
theorem gamma201Pass : gamma201Ids.all (gammaTest 2) = true := by
  simp only [gamma201Ids,List.all_cons,List.all_nil,gamma201At005,gamma201At006,gamma201At007,gamma201At008,gamma201At009,Bool.and_self]

end Frankl.Certificate.Data
