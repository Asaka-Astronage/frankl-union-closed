module

public import CertData.Gamma100
public import CertData.Gamma101
public import CertData.Gamma102
public import CertData.Gamma103
public import CertData.Gamma104

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem gamma1All : (List.range 23).all (gammaTest 1) = true := by
  rw [show List.range 23 = gamma100Ids ++ gamma101Ids ++ gamma102Ids ++ gamma103Ids ++ gamma104Ids by decide +kernel]
  simp only [List.all_append,gamma100Pass,gamma101Pass,gamma102Pass,gamma103Pass,gamma104Pass, Bool.and_self]

end Frankl.Certificate.Data
