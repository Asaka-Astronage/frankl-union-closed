module

public import CertData.Gamma200
public import CertData.Gamma201
public import CertData.Gamma202
public import CertData.Gamma203
public import CertData.Gamma204

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem gamma2All : (List.range 23).all (gammaTest 2) = true := by
  rw [show List.range 23 = gamma200Ids ++ gamma201Ids ++ gamma202Ids ++ gamma203Ids ++ gamma204Ids by decide +kernel]
  simp only [List.all_append,gamma200Pass,gamma201Pass,gamma202Pass,gamma203Pass,gamma204Pass, Bool.and_self]

end Frankl.Certificate.Data
