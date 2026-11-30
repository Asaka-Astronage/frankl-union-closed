module

public import CertData.Buckets

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def index18Ids : List ℕ := [540,541,542,543,544,545,546,547,548,549,550,551,552,553,554,555,556,557,558,559,560,561,562,563,564,565,566,567,568,569]
theorem index18Pass : index18Ids.all (bucketOK) = true := by decide +kernel

end Frankl.Certificate.Data
