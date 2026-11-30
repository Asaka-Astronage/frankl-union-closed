module

public import CertData.Buckets

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def index04Ids : List ℕ := [120,121,122,123,124,125,126,127,128,129,130,131,132,133,134,135,136,137,138,139,140,141,142,143,144,145,146,147,148,149]
theorem index04Pass : index04Ids.all (bucketOK) = true := by decide +kernel

end Frankl.Certificate.Data
