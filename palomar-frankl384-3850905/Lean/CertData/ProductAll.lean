module

public import CertData.Product00
public import CertData.Product01
public import CertData.Product02
public import CertData.Product03
public import CertData.Product04
public import CertData.Product05
public import CertData.Product06
public import CertData.Product07
public import CertData.Product08
public import CertData.Product09
public import CertData.Product10
public import CertData.Product11

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem productAll : (List.range 141).all (productOKAt) = true := by
  rw [show List.range 141 = product00Ids ++ product01Ids ++ product02Ids ++ product03Ids ++ product04Ids ++ product05Ids ++ product06Ids ++ product07Ids ++ product08Ids ++ product09Ids ++ product10Ids ++ product11Ids by decide +kernel]
  simp only [List.all_append,product00Pass,product01Pass,product02Pass,product03Pass,product04Pass,product05Pass,product06Pass,product07Pass,product08Pass,product09Pass,product10Pass,product11Pass, Bool.and_self]

end Frankl.Certificate.Data
