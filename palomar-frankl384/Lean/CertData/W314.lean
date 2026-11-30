module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w314Ids : List ℕ := [126,127,128,129,130,131,132,133,134]
private theorem w314At126Chunk00 : wChunk 3 126 0 = true := (Fast.chunk_eq 3 126 0).symm.trans (by decide +kernel)
private theorem w314At126Chunk01 : wChunk 3 126 1 = true := (Fast.chunk_eq 3 126 1).symm.trans (by decide +kernel)
private theorem w314At126 : (wTest 3) 126 = true := by
  change [0,1].all (wChunk 3 126) = true
  simp only [List.all_cons,List.all_nil,w314At126Chunk00,w314At126Chunk01,Bool.and_self]
private theorem w314At127Chunk00 : wChunk 3 127 0 = true := (Fast.chunk_eq 3 127 0).symm.trans (by decide +kernel)
private theorem w314At127Chunk01 : wChunk 3 127 1 = true := (Fast.chunk_eq 3 127 1).symm.trans (by decide +kernel)
private theorem w314At127 : (wTest 3) 127 = true := by
  change [0,1].all (wChunk 3 127) = true
  simp only [List.all_cons,List.all_nil,w314At127Chunk00,w314At127Chunk01,Bool.and_self]
private theorem w314At128Chunk00 : wChunk 3 128 0 = true := (Fast.chunk_eq 3 128 0).symm.trans (by decide +kernel)
private theorem w314At128Chunk01 : wChunk 3 128 1 = true := (Fast.chunk_eq 3 128 1).symm.trans (by decide +kernel)
private theorem w314At128 : (wTest 3) 128 = true := by
  change [0,1].all (wChunk 3 128) = true
  simp only [List.all_cons,List.all_nil,w314At128Chunk00,w314At128Chunk01,Bool.and_self]
private theorem w314At129Chunk00 : wChunk 3 129 0 = true := (Fast.chunk_eq 3 129 0).symm.trans (by decide +kernel)
private theorem w314At129Chunk01 : wChunk 3 129 1 = true := (Fast.chunk_eq 3 129 1).symm.trans (by decide +kernel)
private theorem w314At129 : (wTest 3) 129 = true := by
  change [0,1].all (wChunk 3 129) = true
  simp only [List.all_cons,List.all_nil,w314At129Chunk00,w314At129Chunk01,Bool.and_self]
private theorem w314At130Chunk00 : wChunk 3 130 0 = true := (Fast.chunk_eq 3 130 0).symm.trans (by decide +kernel)
private theorem w314At130Chunk01 : wChunk 3 130 1 = true := (Fast.chunk_eq 3 130 1).symm.trans (by decide +kernel)
private theorem w314At130 : (wTest 3) 130 = true := by
  change [0,1].all (wChunk 3 130) = true
  simp only [List.all_cons,List.all_nil,w314At130Chunk00,w314At130Chunk01,Bool.and_self]
private theorem w314At131Chunk00 : wChunk 3 131 0 = true := (Fast.chunk_eq 3 131 0).symm.trans (by decide +kernel)
private theorem w314At131Chunk01 : wChunk 3 131 1 = true := (Fast.chunk_eq 3 131 1).symm.trans (by decide +kernel)
private theorem w314At131 : (wTest 3) 131 = true := by
  change [0,1].all (wChunk 3 131) = true
  simp only [List.all_cons,List.all_nil,w314At131Chunk00,w314At131Chunk01,Bool.and_self]
private theorem w314At132Chunk00 : wChunk 3 132 0 = true := (Fast.chunk_eq 3 132 0).symm.trans (by decide +kernel)
private theorem w314At132Chunk01 : wChunk 3 132 1 = true := (Fast.chunk_eq 3 132 1).symm.trans (by decide +kernel)
private theorem w314At132 : (wTest 3) 132 = true := by
  change [0,1].all (wChunk 3 132) = true
  simp only [List.all_cons,List.all_nil,w314At132Chunk00,w314At132Chunk01,Bool.and_self]
private theorem w314At133Chunk00 : wChunk 3 133 0 = true := (Fast.chunk_eq 3 133 0).symm.trans (by decide +kernel)
private theorem w314At133 : (wTest 3) 133 = true := by
  change [0].all (wChunk 3 133) = true
  simp only [List.all_cons,List.all_nil,w314At133Chunk00,Bool.and_self]
private theorem w314At134Chunk00 : wChunk 3 134 0 = true := (Fast.chunk_eq 3 134 0).symm.trans (by decide +kernel)
private theorem w314At134 : (wTest 3) 134 = true := by
  change [0].all (wChunk 3 134) = true
  simp only [List.all_cons,List.all_nil,w314At134Chunk00,Bool.and_self]
theorem w314Pass : w314Ids.all (wTest 3) = true := by
  simp only [w314Ids,List.all_cons,List.all_nil,w314At126,w314At127,w314At128,w314At129,w314At130,w314At131,w314At132,w314At133,w314At134,Bool.and_self]

end Frankl.Certificate.Data
