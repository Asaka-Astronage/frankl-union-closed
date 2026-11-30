module

public import CertData.Cell00
public import CertData.Cell01
public import CertData.Cell02
public import CertData.Cell03
public import CertData.Cell04
public import CertData.Cell05
public import CertData.Cell06

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

theorem cellAll : (List.range 140).all (cellOKAt) = true := by
  rw [show List.range 140 = cell00Ids ++ cell01Ids ++ cell02Ids ++ cell03Ids ++ cell04Ids ++ cell05Ids ++ cell06Ids by decide +kernel]
  simp only [List.all_append,cell00Pass,cell01Pass,cell02Pass,cell03Pass,cell04Pass,cell05Pass,cell06Pass, Bool.and_self]

end Frankl.Certificate.Data
