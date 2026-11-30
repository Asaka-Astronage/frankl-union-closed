module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w014Ids : List ℕ := [126,127,128,129,130,131,132,133,134]
private theorem w014At126Chunk00 : wChunk 0 126 0 = true := (Fast.chunk_eq 0 126 0).symm.trans (by decide +kernel)
private theorem w014At126Chunk01 : wChunk 0 126 1 = true := (Fast.chunk_eq 0 126 1).symm.trans (by decide +kernel)
private theorem w014At126 : (wTest 0) 126 = true := by
  change [0,1].all (wChunk 0 126) = true
  simp only [List.all_cons,List.all_nil,w014At126Chunk00,w014At126Chunk01,Bool.and_self]
private theorem w014At127Chunk00 : wChunk 0 127 0 = true := (Fast.chunk_eq 0 127 0).symm.trans (by decide +kernel)
private theorem w014At127Chunk01 : wChunk 0 127 1 = true := (Fast.chunk_eq 0 127 1).symm.trans (by decide +kernel)
private theorem w014At127 : (wTest 0) 127 = true := by
  change [0,1].all (wChunk 0 127) = true
  simp only [List.all_cons,List.all_nil,w014At127Chunk00,w014At127Chunk01,Bool.and_self]
private theorem w014At128Chunk00 : wChunk 0 128 0 = true := (Fast.chunk_eq 0 128 0).symm.trans (by decide +kernel)
private theorem w014At128Chunk01 : wChunk 0 128 1 = true := (Fast.chunk_eq 0 128 1).symm.trans (by decide +kernel)
private theorem w014At128 : (wTest 0) 128 = true := by
  change [0,1].all (wChunk 0 128) = true
  simp only [List.all_cons,List.all_nil,w014At128Chunk00,w014At128Chunk01,Bool.and_self]
private theorem w014At129Chunk00 : wChunk 0 129 0 = true := (Fast.chunk_eq 0 129 0).symm.trans (by decide +kernel)
private theorem w014At129Chunk01 : wChunk 0 129 1 = true := (Fast.chunk_eq 0 129 1).symm.trans (by decide +kernel)
private theorem w014At129 : (wTest 0) 129 = true := by
  change [0,1].all (wChunk 0 129) = true
  simp only [List.all_cons,List.all_nil,w014At129Chunk00,w014At129Chunk01,Bool.and_self]
private theorem w014At130Chunk00 : wChunk 0 130 0 = true := (Fast.chunk_eq 0 130 0).symm.trans (by decide +kernel)
private theorem w014At130Chunk01 : wChunk 0 130 1 = true := (Fast.chunk_eq 0 130 1).symm.trans (by decide +kernel)
private theorem w014At130 : (wTest 0) 130 = true := by
  change [0,1].all (wChunk 0 130) = true
  simp only [List.all_cons,List.all_nil,w014At130Chunk00,w014At130Chunk01,Bool.and_self]
private theorem w014At131Chunk00 : wChunk 0 131 0 = true := (Fast.chunk_eq 0 131 0).symm.trans (by decide +kernel)
private theorem w014At131Chunk01 : wChunk 0 131 1 = true := (Fast.chunk_eq 0 131 1).symm.trans (by decide +kernel)
private theorem w014At131 : (wTest 0) 131 = true := by
  change [0,1].all (wChunk 0 131) = true
  simp only [List.all_cons,List.all_nil,w014At131Chunk00,w014At131Chunk01,Bool.and_self]
private theorem w014At132Chunk00 : wChunk 0 132 0 = true := (Fast.chunk_eq 0 132 0).symm.trans (by decide +kernel)
private theorem w014At132Chunk01 : wChunk 0 132 1 = true := (Fast.chunk_eq 0 132 1).symm.trans (by decide +kernel)
private theorem w014At132 : (wTest 0) 132 = true := by
  change [0,1].all (wChunk 0 132) = true
  simp only [List.all_cons,List.all_nil,w014At132Chunk00,w014At132Chunk01,Bool.and_self]
private theorem w014At133Chunk00 : wChunk 0 133 0 = true := (Fast.chunk_eq 0 133 0).symm.trans (by decide +kernel)
private theorem w014At133 : (wTest 0) 133 = true := by
  change [0].all (wChunk 0 133) = true
  simp only [List.all_cons,List.all_nil,w014At133Chunk00,Bool.and_self]
private theorem w014At134Chunk00 : wChunk 0 134 0 = true := (Fast.chunk_eq 0 134 0).symm.trans (by decide +kernel)
private theorem w014At134 : (wTest 0) 134 = true := by
  change [0].all (wChunk 0 134) = true
  simp only [List.all_cons,List.all_nil,w014At134Chunk00,Bool.and_self]
theorem w014Pass : w014Ids.all (wTest 0) = true := by
  simp only [w014Ids,List.all_cons,List.all_nil,w014At126,w014At127,w014At128,w014At129,w014At130,w014At131,w014At132,w014At133,w014At134,Bool.and_self]

end Frankl.Certificate.Data
