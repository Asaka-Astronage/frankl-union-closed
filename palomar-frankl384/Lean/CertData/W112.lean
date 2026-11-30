module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w112Ids : List ℕ := [108,109,110,111,112,113,114,115,116]
private theorem w112At108Chunk00 : wChunk 1 108 0 = true := (Fast.chunk_eq 1 108 0).symm.trans (by decide +kernel)
private theorem w112At108Chunk01 : wChunk 1 108 1 = true := (Fast.chunk_eq 1 108 1).symm.trans (by decide +kernel)
private theorem w112At108Chunk02 : wChunk 1 108 2 = true := (Fast.chunk_eq 1 108 2).symm.trans (by decide +kernel)
private theorem w112At108Chunk03 : wChunk 1 108 3 = true := (Fast.chunk_eq 1 108 3).symm.trans (by decide +kernel)
private theorem w112At108Chunk04 : wChunk 1 108 4 = true := (Fast.chunk_eq 1 108 4).symm.trans (by decide +kernel)
private theorem w112At108 : (wTest 1) 108 = true := by
  change [0,1,2,3,4].all (wChunk 1 108) = true
  simp only [List.all_cons,List.all_nil,w112At108Chunk00,w112At108Chunk01,w112At108Chunk02,w112At108Chunk03,w112At108Chunk04,Bool.and_self]
private theorem w112At109Chunk00 : wChunk 1 109 0 = true := (Fast.chunk_eq 1 109 0).symm.trans (by decide +kernel)
private theorem w112At109Chunk01 : wChunk 1 109 1 = true := (Fast.chunk_eq 1 109 1).symm.trans (by decide +kernel)
private theorem w112At109Chunk02 : wChunk 1 109 2 = true := (Fast.chunk_eq 1 109 2).symm.trans (by decide +kernel)
private theorem w112At109Chunk03 : wChunk 1 109 3 = true := (Fast.chunk_eq 1 109 3).symm.trans (by decide +kernel)
private theorem w112At109 : (wTest 1) 109 = true := by
  change [0,1,2,3].all (wChunk 1 109) = true
  simp only [List.all_cons,List.all_nil,w112At109Chunk00,w112At109Chunk01,w112At109Chunk02,w112At109Chunk03,Bool.and_self]
private theorem w112At110Chunk00 : wChunk 1 110 0 = true := (Fast.chunk_eq 1 110 0).symm.trans (by decide +kernel)
private theorem w112At110Chunk01 : wChunk 1 110 1 = true := (Fast.chunk_eq 1 110 1).symm.trans (by decide +kernel)
private theorem w112At110Chunk02 : wChunk 1 110 2 = true := (Fast.chunk_eq 1 110 2).symm.trans (by decide +kernel)
private theorem w112At110Chunk03 : wChunk 1 110 3 = true := (Fast.chunk_eq 1 110 3).symm.trans (by decide +kernel)
private theorem w112At110 : (wTest 1) 110 = true := by
  change [0,1,2,3].all (wChunk 1 110) = true
  simp only [List.all_cons,List.all_nil,w112At110Chunk00,w112At110Chunk01,w112At110Chunk02,w112At110Chunk03,Bool.and_self]
private theorem w112At111Chunk00 : wChunk 1 111 0 = true := (Fast.chunk_eq 1 111 0).symm.trans (by decide +kernel)
private theorem w112At111Chunk01 : wChunk 1 111 1 = true := (Fast.chunk_eq 1 111 1).symm.trans (by decide +kernel)
private theorem w112At111Chunk02 : wChunk 1 111 2 = true := (Fast.chunk_eq 1 111 2).symm.trans (by decide +kernel)
private theorem w112At111Chunk03 : wChunk 1 111 3 = true := (Fast.chunk_eq 1 111 3).symm.trans (by decide +kernel)
private theorem w112At111 : (wTest 1) 111 = true := by
  change [0,1,2,3].all (wChunk 1 111) = true
  simp only [List.all_cons,List.all_nil,w112At111Chunk00,w112At111Chunk01,w112At111Chunk02,w112At111Chunk03,Bool.and_self]
private theorem w112At112Chunk00 : wChunk 1 112 0 = true := (Fast.chunk_eq 1 112 0).symm.trans (by decide +kernel)
private theorem w112At112Chunk01 : wChunk 1 112 1 = true := (Fast.chunk_eq 1 112 1).symm.trans (by decide +kernel)
private theorem w112At112Chunk02 : wChunk 1 112 2 = true := (Fast.chunk_eq 1 112 2).symm.trans (by decide +kernel)
private theorem w112At112Chunk03 : wChunk 1 112 3 = true := (Fast.chunk_eq 1 112 3).symm.trans (by decide +kernel)
private theorem w112At112 : (wTest 1) 112 = true := by
  change [0,1,2,3].all (wChunk 1 112) = true
  simp only [List.all_cons,List.all_nil,w112At112Chunk00,w112At112Chunk01,w112At112Chunk02,w112At112Chunk03,Bool.and_self]
private theorem w112At113Chunk00 : wChunk 1 113 0 = true := (Fast.chunk_eq 1 113 0).symm.trans (by decide +kernel)
private theorem w112At113Chunk01 : wChunk 1 113 1 = true := (Fast.chunk_eq 1 113 1).symm.trans (by decide +kernel)
private theorem w112At113Chunk02 : wChunk 1 113 2 = true := (Fast.chunk_eq 1 113 2).symm.trans (by decide +kernel)
private theorem w112At113Chunk03 : wChunk 1 113 3 = true := (Fast.chunk_eq 1 113 3).symm.trans (by decide +kernel)
private theorem w112At113 : (wTest 1) 113 = true := by
  change [0,1,2,3].all (wChunk 1 113) = true
  simp only [List.all_cons,List.all_nil,w112At113Chunk00,w112At113Chunk01,w112At113Chunk02,w112At113Chunk03,Bool.and_self]
private theorem w112At114Chunk00 : wChunk 1 114 0 = true := (Fast.chunk_eq 1 114 0).symm.trans (by decide +kernel)
private theorem w112At114Chunk01 : wChunk 1 114 1 = true := (Fast.chunk_eq 1 114 1).symm.trans (by decide +kernel)
private theorem w112At114Chunk02 : wChunk 1 114 2 = true := (Fast.chunk_eq 1 114 2).symm.trans (by decide +kernel)
private theorem w112At114Chunk03 : wChunk 1 114 3 = true := (Fast.chunk_eq 1 114 3).symm.trans (by decide +kernel)
private theorem w112At114 : (wTest 1) 114 = true := by
  change [0,1,2,3].all (wChunk 1 114) = true
  simp only [List.all_cons,List.all_nil,w112At114Chunk00,w112At114Chunk01,w112At114Chunk02,w112At114Chunk03,Bool.and_self]
private theorem w112At115Chunk00 : wChunk 1 115 0 = true := (Fast.chunk_eq 1 115 0).symm.trans (by decide +kernel)
private theorem w112At115Chunk01 : wChunk 1 115 1 = true := (Fast.chunk_eq 1 115 1).symm.trans (by decide +kernel)
private theorem w112At115Chunk02 : wChunk 1 115 2 = true := (Fast.chunk_eq 1 115 2).symm.trans (by decide +kernel)
private theorem w112At115Chunk03 : wChunk 1 115 3 = true := (Fast.chunk_eq 1 115 3).symm.trans (by decide +kernel)
private theorem w112At115 : (wTest 1) 115 = true := by
  change [0,1,2,3].all (wChunk 1 115) = true
  simp only [List.all_cons,List.all_nil,w112At115Chunk00,w112At115Chunk01,w112At115Chunk02,w112At115Chunk03,Bool.and_self]
private theorem w112At116Chunk00 : wChunk 1 116 0 = true := (Fast.chunk_eq 1 116 0).symm.trans (by decide +kernel)
private theorem w112At116Chunk01 : wChunk 1 116 1 = true := (Fast.chunk_eq 1 116 1).symm.trans (by decide +kernel)
private theorem w112At116Chunk02 : wChunk 1 116 2 = true := (Fast.chunk_eq 1 116 2).symm.trans (by decide +kernel)
private theorem w112At116Chunk03 : wChunk 1 116 3 = true := (Fast.chunk_eq 1 116 3).symm.trans (by decide +kernel)
private theorem w112At116 : (wTest 1) 116 = true := by
  change [0,1,2,3].all (wChunk 1 116) = true
  simp only [List.all_cons,List.all_nil,w112At116Chunk00,w112At116Chunk01,w112At116Chunk02,w112At116Chunk03,Bool.and_self]
theorem w112Pass : w112Ids.all (wTest 1) = true := by
  simp only [w112Ids,List.all_cons,List.all_nil,w112At108,w112At109,w112At110,w112At111,w112At112,w112At113,w112At114,w112At115,w112At116,Bool.and_self]

end Frankl.Certificate.Data
