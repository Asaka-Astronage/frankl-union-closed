module

public import TypedRows

@[expose] public section

namespace Frankl.Certificate.Data

set_option maxRecDepth 16000 in
set_option maxHeartbeats 0 in
theorem coding_all : tags.all (fun r => codingOK r.1)=true := by decide +kernel

end Frankl.Certificate.Data
#print axioms Frankl.Certificate.Data.coding_all
