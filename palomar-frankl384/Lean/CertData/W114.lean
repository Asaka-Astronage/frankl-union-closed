module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w114Ids : List ℕ := [126,127,128,129,130,131,132,133,134]
private theorem w114At126Chunk00 : wChunk 1 126 0 = true := (Fast.chunk_eq 1 126 0).symm.trans (by decide +kernel)
private theorem w114At126Chunk01 : wChunk 1 126 1 = true := (Fast.chunk_eq 1 126 1).symm.trans (by decide +kernel)
private theorem w114At126 : (wTest 1) 126 = true := by
  change [0,1].all (wChunk 1 126) = true
  simp only [List.all_cons,List.all_nil,w114At126Chunk00,w114At126Chunk01,Bool.and_self]
private theorem w114At127Chunk00 : wChunk 1 127 0 = true := (Fast.chunk_eq 1 127 0).symm.trans (by decide +kernel)
private theorem w114At127Chunk01 : wChunk 1 127 1 = true := (Fast.chunk_eq 1 127 1).symm.trans (by decide +kernel)
private theorem w114At127 : (wTest 1) 127 = true := by
  change [0,1].all (wChunk 1 127) = true
  simp only [List.all_cons,List.all_nil,w114At127Chunk00,w114At127Chunk01,Bool.and_self]
private theorem w114At128Chunk00 : wChunk 1 128 0 = true := (Fast.chunk_eq 1 128 0).symm.trans (by decide +kernel)
private theorem w114At128Chunk01 : wChunk 1 128 1 = true := (Fast.chunk_eq 1 128 1).symm.trans (by decide +kernel)
private theorem w114At128 : (wTest 1) 128 = true := by
  change [0,1].all (wChunk 1 128) = true
  simp only [List.all_cons,List.all_nil,w114At128Chunk00,w114At128Chunk01,Bool.and_self]
private theorem w114At129Chunk00 : wChunk 1 129 0 = true := (Fast.chunk_eq 1 129 0).symm.trans (by decide +kernel)
private theorem w114At129Chunk01 : wChunk 1 129 1 = true := (Fast.chunk_eq 1 129 1).symm.trans (by decide +kernel)
private theorem w114At129 : (wTest 1) 129 = true := by
  change [0,1].all (wChunk 1 129) = true
  simp only [List.all_cons,List.all_nil,w114At129Chunk00,w114At129Chunk01,Bool.and_self]
private theorem w114At130Chunk00 : wChunk 1 130 0 = true := (Fast.chunk_eq 1 130 0).symm.trans (by decide +kernel)
private theorem w114At130Chunk01 : wChunk 1 130 1 = true := (Fast.chunk_eq 1 130 1).symm.trans (by decide +kernel)
private theorem w114At130 : (wTest 1) 130 = true := by
  change [0,1].all (wChunk 1 130) = true
  simp only [List.all_cons,List.all_nil,w114At130Chunk00,w114At130Chunk01,Bool.and_self]
private theorem w114At131Chunk00 : wChunk 1 131 0 = true := (Fast.chunk_eq 1 131 0).symm.trans (by decide +kernel)
private theorem w114At131Chunk01 : wChunk 1 131 1 = true := (Fast.chunk_eq 1 131 1).symm.trans (by decide +kernel)
private theorem w114At131 : (wTest 1) 131 = true := by
  change [0,1].all (wChunk 1 131) = true
  simp only [List.all_cons,List.all_nil,w114At131Chunk00,w114At131Chunk01,Bool.and_self]
private theorem w114At132Chunk00 : wChunk 1 132 0 = true := (Fast.chunk_eq 1 132 0).symm.trans (by decide +kernel)
private theorem w114At132Chunk01 : wChunk 1 132 1 = true := (Fast.chunk_eq 1 132 1).symm.trans (by decide +kernel)
private theorem w114At132 : (wTest 1) 132 = true := by
  change [0,1].all (wChunk 1 132) = true
  simp only [List.all_cons,List.all_nil,w114At132Chunk00,w114At132Chunk01,Bool.and_self]
private theorem w114At133Chunk00 : wChunk 1 133 0 = true := (Fast.chunk_eq 1 133 0).symm.trans (by decide +kernel)
private theorem w114At133 : (wTest 1) 133 = true := by
  change [0].all (wChunk 1 133) = true
  simp only [List.all_cons,List.all_nil,w114At133Chunk00,Bool.and_self]
private theorem w114At134Chunk00 : wChunk 1 134 0 = true := (Fast.chunk_eq 1 134 0).symm.trans (by decide +kernel)
private theorem w114At134 : (wTest 1) 134 = true := by
  change [0].all (wChunk 1 134) = true
  simp only [List.all_cons,List.all_nil,w114At134Chunk00,Bool.and_self]
theorem w114Pass : w114Ids.all (wTest 1) = true := by
  simp only [w114Ids,List.all_cons,List.all_nil,w114At126,w114At127,w114At128,w114At129,w114At130,w114At131,w114At132,w114At133,w114At134,Bool.and_self]

end Frankl.Certificate.Data
