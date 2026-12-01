module

public import CertData.GeometryChecks

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def product01Ids : List ℕ := [12,13,14,15,16,17,18,19,20,21,22,23]
private theorem product01At012 : (productOKAt) 12 = true := by decide +kernel
private theorem product01At013 : (productOKAt) 13 = true := by decide +kernel
private theorem product01At014 : (productOKAt) 14 = true := by decide +kernel
private theorem product01At015 : (productOKAt) 15 = true := by decide +kernel
private theorem product01At016 : (productOKAt) 16 = true := by decide +kernel
private theorem product01At017 : (productOKAt) 17 = true := by decide +kernel
private theorem product01At018 : (productOKAt) 18 = true := by decide +kernel
private theorem product01At019 : (productOKAt) 19 = true := by decide +kernel
private theorem product01At020 : (productOKAt) 20 = true := by decide +kernel
private theorem product01At021 : (productOKAt) 21 = true := by decide +kernel
private theorem product01At022 : (productOKAt) 22 = true := by decide +kernel
private theorem product01At023 : (productOKAt) 23 = true := by decide +kernel
theorem product01Pass : product01Ids.all (productOKAt) = true := by
  simp only [product01Ids,List.all_cons,List.all_nil,product01At012,product01At013,product01At014,product01At015,product01At016,product01At017,product01At018,product01At019,product01At020,product01At021,product01At022,product01At023,Bool.and_self]

end Frankl.Certificate.Data
