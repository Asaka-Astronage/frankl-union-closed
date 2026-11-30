module

public import CertData.W000
public import CertData.W001
public import CertData.W002
public import CertData.W003
public import CertData.W004
public import CertData.W005
public import CertData.W006
public import CertData.W007
public import CertData.W008
public import CertData.W009
public import CertData.W010
public import CertData.W011
public import CertData.W012
public import CertData.W013
public import CertData.W014
public import CertData.W015

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem w0All : (List.range 141).all (wTest 0) = true := by
  rw [show List.range 141 = w000Ids ++ w001Ids ++ w002Ids ++ w003Ids ++ w004Ids ++ w005Ids ++ w006Ids ++ w007Ids ++ w008Ids ++ w009Ids ++ w010Ids ++ w011Ids ++ w012Ids ++ w013Ids ++ w014Ids ++ w015Ids by decide +kernel]
  simp only [List.all_append,w000Pass,w001Pass,w002Pass,w003Pass,w004Pass,w005Pass,w006Pass,w007Pass,w008Pass,w009Pass,w010Pass,w011Pass,w012Pass,w013Pass,w014Pass,w015Pass, Bool.and_self]

end Frankl.Certificate.Data
