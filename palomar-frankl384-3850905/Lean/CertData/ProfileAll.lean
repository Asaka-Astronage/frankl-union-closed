module

public import CertData.Profile00
public import CertData.Profile01
public import CertData.Profile02
public import CertData.Profile03
public import CertData.Profile04
public import CertData.Profile05
public import CertData.Profile06

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem profileAll : (List.range 140).all (profileOKAt) = true := by
  rw [show List.range 140 = profile00Ids ++ profile01Ids ++ profile02Ids ++ profile03Ids ++ profile04Ids ++ profile05Ids ++ profile06Ids by decide +kernel]
  simp only [List.all_append,profile00Pass,profile01Pass,profile02Pass,profile03Pass,profile04Pass,profile05Pass,profile06Pass, Bool.and_self]

end Frankl.Certificate.Data
