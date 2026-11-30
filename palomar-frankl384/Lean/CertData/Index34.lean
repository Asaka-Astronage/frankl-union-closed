module

public import CertData.Buckets

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def index34Ids : List ℕ := [1020,1021,1022,1023,1024,1025,1026,1027,1028,1029,1030,1031,1032,1033,1034,1035,1036,1037,1038,1039,1040,1041,1042,1043,1044,1045,1046,1047,1048,1049]
theorem index34Pass : index34Ids.all (bucketOK) = true := by decide +kernel

end Frankl.Certificate.Data
