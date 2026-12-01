module

public import CertData.Node00
public import CertData.Node01
public import CertData.Node02
public import CertData.Node03
public import CertData.Node04
public import CertData.Node05
public import CertData.Node06
public import CertData.Node07

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem nodeAll : (List.range 141).all (nodeOKAt) = true := by
  rw [show List.range 141 = node00Ids ++ node01Ids ++ node02Ids ++ node03Ids ++ node04Ids ++ node05Ids ++ node06Ids ++ node07Ids by decide +kernel]
  simp only [List.all_append,node00Pass,node01Pass,node02Pass,node03Pass,node04Pass,node05Pass,node06Pass,node07Pass, Bool.and_self]

end Frankl.Certificate.Data
