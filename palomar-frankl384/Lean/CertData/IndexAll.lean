module

public import CertData.Index00
public import CertData.Index01
public import CertData.Index02
public import CertData.Index03
public import CertData.Index04
public import CertData.Index05
public import CertData.Index06
public import CertData.Index07
public import CertData.Index08
public import CertData.Index09
public import CertData.Index10
public import CertData.Index11
public import CertData.Index12
public import CertData.Index13
public import CertData.Index14
public import CertData.Index15
public import CertData.Index16
public import CertData.Index17
public import CertData.Index18
public import CertData.Index19
public import CertData.Index20
public import CertData.Index21
public import CertData.Index22
public import CertData.Index23
public import CertData.Index24
public import CertData.Index25
public import CertData.Index26
public import CertData.Index27
public import CertData.Index28
public import CertData.Index29
public import CertData.Index30
public import CertData.Index31
public import CertData.Index32
public import CertData.Index33
public import CertData.Index34
public import CertData.Index35
public import CertData.Index36
public import CertData.Index37

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem indexAll : (List.range 1140).all (bucketOK) = true := by
  rw [show List.range 1140 = index00Ids ++ index01Ids ++ index02Ids ++ index03Ids ++ index04Ids ++ index05Ids ++ index06Ids ++ index07Ids ++ index08Ids ++ index09Ids ++ index10Ids ++ index11Ids ++ index12Ids ++ index13Ids ++ index14Ids ++ index15Ids ++ index16Ids ++ index17Ids ++ index18Ids ++ index19Ids ++ index20Ids ++ index21Ids ++ index22Ids ++ index23Ids ++ index24Ids ++ index25Ids ++ index26Ids ++ index27Ids ++ index28Ids ++ index29Ids ++ index30Ids ++ index31Ids ++ index32Ids ++ index33Ids ++ index34Ids ++ index35Ids ++ index36Ids ++ index37Ids by decide +kernel]
  simp only [List.all_append,index00Pass,index01Pass,index02Pass,index03Pass,index04Pass,index05Pass,index06Pass,index07Pass,index08Pass,index09Pass,index10Pass,index11Pass,index12Pass,index13Pass,index14Pass,index15Pass,index16Pass,index17Pass,index18Pass,index19Pass,index20Pass,index21Pass,index22Pass,index23Pass,index24Pass,index25Pass,index26Pass,index27Pass,index28Pass,index29Pass,index30Pass,index31Pass,index32Pass,index33Pass,index34Pass,index35Pass,index36Pass,index37Pass, Bool.and_self]

end Frankl.Certificate.Data
