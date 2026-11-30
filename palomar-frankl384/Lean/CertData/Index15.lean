module

public import CertData.Buckets

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def index15Ids : List ℕ := [450,451,452,453,454,455,456,457,458,459,460,461,462,463,464,465,466,467,468,469,470,471,472,473,474,475,476,477,478,479]
theorem index15Pass : index15Ids.all (bucketOK) = true := by decide +kernel

end Frankl.Certificate.Data
