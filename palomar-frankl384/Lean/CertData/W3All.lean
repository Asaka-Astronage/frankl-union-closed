module

public import CertData.W300
public import CertData.W301
public import CertData.W302
public import CertData.W303
public import CertData.W304
public import CertData.W305
public import CertData.W306
public import CertData.W307
public import CertData.W308
public import CertData.W309
public import CertData.W310
public import CertData.W311
public import CertData.W312
public import CertData.W313
public import CertData.W314
public import CertData.W315

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem w3All : (List.range 141).all (wTest 3) = true := by
  rw [show List.range 141 = w300Ids ++ w301Ids ++ w302Ids ++ w303Ids ++ w304Ids ++ w305Ids ++ w306Ids ++ w307Ids ++ w308Ids ++ w309Ids ++ w310Ids ++ w311Ids ++ w312Ids ++ w313Ids ++ w314Ids ++ w315Ids by decide +kernel]
  simp only [List.all_append,w300Pass,w301Pass,w302Pass,w303Pass,w304Pass,w305Pass,w306Pass,w307Pass,w308Pass,w309Pass,w310Pass,w311Pass,w312Pass,w313Pass,w314Pass,w315Pass, Bool.and_self]

end Frankl.Certificate.Data
