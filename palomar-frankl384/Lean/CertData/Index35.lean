module

public import CertData.Buckets

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def index35Ids : List ℕ := [1050,1051,1052,1053,1054,1055,1056,1057,1058,1059,1060,1061,1062,1063,1064,1065,1066,1067,1068,1069,1070,1071,1072,1073,1074,1075,1076,1077,1078,1079]
theorem index35Pass : index35Ids.all (bucketOK) = true := by decide +kernel

end Frankl.Certificate.Data
