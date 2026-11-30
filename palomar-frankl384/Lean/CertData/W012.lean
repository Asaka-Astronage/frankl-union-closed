module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w012Ids : List ℕ := [108,109,110,111,112,113,114,115,116]
private theorem w012At108Chunk00 : wChunk 0 108 0 = true := (Fast.chunk_eq 0 108 0).symm.trans (by decide +kernel)
private theorem w012At108Chunk01 : wChunk 0 108 1 = true := (Fast.chunk_eq 0 108 1).symm.trans (by decide +kernel)
private theorem w012At108Chunk02 : wChunk 0 108 2 = true := (Fast.chunk_eq 0 108 2).symm.trans (by decide +kernel)
private theorem w012At108Chunk03 : wChunk 0 108 3 = true := (Fast.chunk_eq 0 108 3).symm.trans (by decide +kernel)
private theorem w012At108Chunk04 : wChunk 0 108 4 = true := (Fast.chunk_eq 0 108 4).symm.trans (by decide +kernel)
private theorem w012At108 : (wTest 0) 108 = true := by
  change [0,1,2,3,4].all (wChunk 0 108) = true
  simp only [List.all_cons,List.all_nil,w012At108Chunk00,w012At108Chunk01,w012At108Chunk02,w012At108Chunk03,w012At108Chunk04,Bool.and_self]
private theorem w012At109Chunk00 : wChunk 0 109 0 = true := (Fast.chunk_eq 0 109 0).symm.trans (by decide +kernel)
private theorem w012At109Chunk01 : wChunk 0 109 1 = true := (Fast.chunk_eq 0 109 1).symm.trans (by decide +kernel)
private theorem w012At109Chunk02 : wChunk 0 109 2 = true := (Fast.chunk_eq 0 109 2).symm.trans (by decide +kernel)
private theorem w012At109Chunk03 : wChunk 0 109 3 = true := (Fast.chunk_eq 0 109 3).symm.trans (by decide +kernel)
private theorem w012At109 : (wTest 0) 109 = true := by
  change [0,1,2,3].all (wChunk 0 109) = true
  simp only [List.all_cons,List.all_nil,w012At109Chunk00,w012At109Chunk01,w012At109Chunk02,w012At109Chunk03,Bool.and_self]
private theorem w012At110Chunk00 : wChunk 0 110 0 = true := (Fast.chunk_eq 0 110 0).symm.trans (by decide +kernel)
private theorem w012At110Chunk01 : wChunk 0 110 1 = true := (Fast.chunk_eq 0 110 1).symm.trans (by decide +kernel)
private theorem w012At110Chunk02 : wChunk 0 110 2 = true := (Fast.chunk_eq 0 110 2).symm.trans (by decide +kernel)
private theorem w012At110Chunk03 : wChunk 0 110 3 = true := (Fast.chunk_eq 0 110 3).symm.trans (by decide +kernel)
private theorem w012At110 : (wTest 0) 110 = true := by
  change [0,1,2,3].all (wChunk 0 110) = true
  simp only [List.all_cons,List.all_nil,w012At110Chunk00,w012At110Chunk01,w012At110Chunk02,w012At110Chunk03,Bool.and_self]
private theorem w012At111Chunk00 : wChunk 0 111 0 = true := (Fast.chunk_eq 0 111 0).symm.trans (by decide +kernel)
private theorem w012At111Chunk01 : wChunk 0 111 1 = true := (Fast.chunk_eq 0 111 1).symm.trans (by decide +kernel)
private theorem w012At111Chunk02 : wChunk 0 111 2 = true := (Fast.chunk_eq 0 111 2).symm.trans (by decide +kernel)
private theorem w012At111Chunk03 : wChunk 0 111 3 = true := (Fast.chunk_eq 0 111 3).symm.trans (by decide +kernel)
private theorem w012At111 : (wTest 0) 111 = true := by
  change [0,1,2,3].all (wChunk 0 111) = true
  simp only [List.all_cons,List.all_nil,w012At111Chunk00,w012At111Chunk01,w012At111Chunk02,w012At111Chunk03,Bool.and_self]
private theorem w012At112Chunk00 : wChunk 0 112 0 = true := (Fast.chunk_eq 0 112 0).symm.trans (by decide +kernel)
private theorem w012At112Chunk01 : wChunk 0 112 1 = true := (Fast.chunk_eq 0 112 1).symm.trans (by decide +kernel)
private theorem w012At112Chunk02 : wChunk 0 112 2 = true := (Fast.chunk_eq 0 112 2).symm.trans (by decide +kernel)
private theorem w012At112Chunk03 : wChunk 0 112 3 = true := (Fast.chunk_eq 0 112 3).symm.trans (by decide +kernel)
private theorem w012At112 : (wTest 0) 112 = true := by
  change [0,1,2,3].all (wChunk 0 112) = true
  simp only [List.all_cons,List.all_nil,w012At112Chunk00,w012At112Chunk01,w012At112Chunk02,w012At112Chunk03,Bool.and_self]
private theorem w012At113Chunk00 : wChunk 0 113 0 = true := (Fast.chunk_eq 0 113 0).symm.trans (by decide +kernel)
private theorem w012At113Chunk01 : wChunk 0 113 1 = true := (Fast.chunk_eq 0 113 1).symm.trans (by decide +kernel)
private theorem w012At113Chunk02 : wChunk 0 113 2 = true := (Fast.chunk_eq 0 113 2).symm.trans (by decide +kernel)
private theorem w012At113Chunk03 : wChunk 0 113 3 = true := (Fast.chunk_eq 0 113 3).symm.trans (by decide +kernel)
private theorem w012At113 : (wTest 0) 113 = true := by
  change [0,1,2,3].all (wChunk 0 113) = true
  simp only [List.all_cons,List.all_nil,w012At113Chunk00,w012At113Chunk01,w012At113Chunk02,w012At113Chunk03,Bool.and_self]
private theorem w012At114Chunk00 : wChunk 0 114 0 = true := (Fast.chunk_eq 0 114 0).symm.trans (by decide +kernel)
private theorem w012At114Chunk01 : wChunk 0 114 1 = true := (Fast.chunk_eq 0 114 1).symm.trans (by decide +kernel)
private theorem w012At114Chunk02 : wChunk 0 114 2 = true := (Fast.chunk_eq 0 114 2).symm.trans (by decide +kernel)
private theorem w012At114Chunk03 : wChunk 0 114 3 = true := (Fast.chunk_eq 0 114 3).symm.trans (by decide +kernel)
private theorem w012At114 : (wTest 0) 114 = true := by
  change [0,1,2,3].all (wChunk 0 114) = true
  simp only [List.all_cons,List.all_nil,w012At114Chunk00,w012At114Chunk01,w012At114Chunk02,w012At114Chunk03,Bool.and_self]
private theorem w012At115Chunk00 : wChunk 0 115 0 = true := (Fast.chunk_eq 0 115 0).symm.trans (by decide +kernel)
private theorem w012At115Chunk01 : wChunk 0 115 1 = true := (Fast.chunk_eq 0 115 1).symm.trans (by decide +kernel)
private theorem w012At115Chunk02 : wChunk 0 115 2 = true := (Fast.chunk_eq 0 115 2).symm.trans (by decide +kernel)
private theorem w012At115Chunk03 : wChunk 0 115 3 = true := (Fast.chunk_eq 0 115 3).symm.trans (by decide +kernel)
private theorem w012At115 : (wTest 0) 115 = true := by
  change [0,1,2,3].all (wChunk 0 115) = true
  simp only [List.all_cons,List.all_nil,w012At115Chunk00,w012At115Chunk01,w012At115Chunk02,w012At115Chunk03,Bool.and_self]
private theorem w012At116Chunk00 : wChunk 0 116 0 = true := (Fast.chunk_eq 0 116 0).symm.trans (by decide +kernel)
private theorem w012At116Chunk01 : wChunk 0 116 1 = true := (Fast.chunk_eq 0 116 1).symm.trans (by decide +kernel)
private theorem w012At116Chunk02 : wChunk 0 116 2 = true := (Fast.chunk_eq 0 116 2).symm.trans (by decide +kernel)
private theorem w012At116Chunk03 : wChunk 0 116 3 = true := (Fast.chunk_eq 0 116 3).symm.trans (by decide +kernel)
private theorem w012At116 : (wTest 0) 116 = true := by
  change [0,1,2,3].all (wChunk 0 116) = true
  simp only [List.all_cons,List.all_nil,w012At116Chunk00,w012At116Chunk01,w012At116Chunk02,w012At116Chunk03,Bool.and_self]
theorem w012Pass : w012Ids.all (wTest 0) = true := by
  simp only [w012Ids,List.all_cons,List.all_nil,w012At108,w012At109,w012At110,w012At111,w012At112,w012At113,w012At114,w012At115,w012At116,Bool.and_self]

end Frankl.Certificate.Data
