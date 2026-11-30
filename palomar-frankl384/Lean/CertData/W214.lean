module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w214Ids : List ℕ := [126,127,128,129,130,131,132,133,134]
private theorem w214At126Chunk00 : wChunk 2 126 0 = true := (Fast.chunk_eq 2 126 0).symm.trans (by decide +kernel)
private theorem w214At126Chunk01 : wChunk 2 126 1 = true := (Fast.chunk_eq 2 126 1).symm.trans (by decide +kernel)
private theorem w214At126 : (wTest 2) 126 = true := by
  change [0,1].all (wChunk 2 126) = true
  simp only [List.all_cons,List.all_nil,w214At126Chunk00,w214At126Chunk01,Bool.and_self]
private theorem w214At127Chunk00 : wChunk 2 127 0 = true := (Fast.chunk_eq 2 127 0).symm.trans (by decide +kernel)
private theorem w214At127Chunk01 : wChunk 2 127 1 = true := (Fast.chunk_eq 2 127 1).symm.trans (by decide +kernel)
private theorem w214At127 : (wTest 2) 127 = true := by
  change [0,1].all (wChunk 2 127) = true
  simp only [List.all_cons,List.all_nil,w214At127Chunk00,w214At127Chunk01,Bool.and_self]
private theorem w214At128Chunk00 : wChunk 2 128 0 = true := (Fast.chunk_eq 2 128 0).symm.trans (by decide +kernel)
private theorem w214At128Chunk01 : wChunk 2 128 1 = true := (Fast.chunk_eq 2 128 1).symm.trans (by decide +kernel)
private theorem w214At128 : (wTest 2) 128 = true := by
  change [0,1].all (wChunk 2 128) = true
  simp only [List.all_cons,List.all_nil,w214At128Chunk00,w214At128Chunk01,Bool.and_self]
private theorem w214At129Chunk00 : wChunk 2 129 0 = true := (Fast.chunk_eq 2 129 0).symm.trans (by decide +kernel)
private theorem w214At129Chunk01 : wChunk 2 129 1 = true := (Fast.chunk_eq 2 129 1).symm.trans (by decide +kernel)
private theorem w214At129 : (wTest 2) 129 = true := by
  change [0,1].all (wChunk 2 129) = true
  simp only [List.all_cons,List.all_nil,w214At129Chunk00,w214At129Chunk01,Bool.and_self]
private theorem w214At130Chunk00 : wChunk 2 130 0 = true := (Fast.chunk_eq 2 130 0).symm.trans (by decide +kernel)
private theorem w214At130Chunk01 : wChunk 2 130 1 = true := (Fast.chunk_eq 2 130 1).symm.trans (by decide +kernel)
private theorem w214At130 : (wTest 2) 130 = true := by
  change [0,1].all (wChunk 2 130) = true
  simp only [List.all_cons,List.all_nil,w214At130Chunk00,w214At130Chunk01,Bool.and_self]
private theorem w214At131Chunk00 : wChunk 2 131 0 = true := (Fast.chunk_eq 2 131 0).symm.trans (by decide +kernel)
private theorem w214At131Chunk01 : wChunk 2 131 1 = true := (Fast.chunk_eq 2 131 1).symm.trans (by decide +kernel)
private theorem w214At131 : (wTest 2) 131 = true := by
  change [0,1].all (wChunk 2 131) = true
  simp only [List.all_cons,List.all_nil,w214At131Chunk00,w214At131Chunk01,Bool.and_self]
private theorem w214At132Chunk00 : wChunk 2 132 0 = true := (Fast.chunk_eq 2 132 0).symm.trans (by decide +kernel)
private theorem w214At132Chunk01 : wChunk 2 132 1 = true := (Fast.chunk_eq 2 132 1).symm.trans (by decide +kernel)
private theorem w214At132 : (wTest 2) 132 = true := by
  change [0,1].all (wChunk 2 132) = true
  simp only [List.all_cons,List.all_nil,w214At132Chunk00,w214At132Chunk01,Bool.and_self]
private theorem w214At133Chunk00 : wChunk 2 133 0 = true := (Fast.chunk_eq 2 133 0).symm.trans (by decide +kernel)
private theorem w214At133 : (wTest 2) 133 = true := by
  change [0].all (wChunk 2 133) = true
  simp only [List.all_cons,List.all_nil,w214At133Chunk00,Bool.and_self]
private theorem w214At134Chunk00 : wChunk 2 134 0 = true := (Fast.chunk_eq 2 134 0).symm.trans (by decide +kernel)
private theorem w214At134 : (wTest 2) 134 = true := by
  change [0].all (wChunk 2 134) = true
  simp only [List.all_cons,List.all_nil,w214At134Chunk00,Bool.and_self]
theorem w214Pass : w214Ids.all (wTest 2) = true := by
  simp only [w214Ids,List.all_cons,List.all_nil,w214At126,w214At127,w214At128,w214At129,w214At130,w214At131,w214At132,w214At133,w214At134,Bool.and_self]

end Frankl.Certificate.Data
