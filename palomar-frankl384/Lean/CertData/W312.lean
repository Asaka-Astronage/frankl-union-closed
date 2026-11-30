module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w312Ids : List ℕ := [108,109,110,111,112,113,114,115,116]
private theorem w312At108Chunk00 : wChunk 3 108 0 = true := (Fast.chunk_eq 3 108 0).symm.trans (by decide +kernel)
private theorem w312At108Chunk01 : wChunk 3 108 1 = true := (Fast.chunk_eq 3 108 1).symm.trans (by decide +kernel)
private theorem w312At108Chunk02 : wChunk 3 108 2 = true := (Fast.chunk_eq 3 108 2).symm.trans (by decide +kernel)
private theorem w312At108Chunk03 : wChunk 3 108 3 = true := (Fast.chunk_eq 3 108 3).symm.trans (by decide +kernel)
private theorem w312At108Chunk04 : wChunk 3 108 4 = true := (Fast.chunk_eq 3 108 4).symm.trans (by decide +kernel)
private theorem w312At108 : (wTest 3) 108 = true := by
  change [0,1,2,3,4].all (wChunk 3 108) = true
  simp only [List.all_cons,List.all_nil,w312At108Chunk00,w312At108Chunk01,w312At108Chunk02,w312At108Chunk03,w312At108Chunk04,Bool.and_self]
private theorem w312At109Chunk00 : wChunk 3 109 0 = true := (Fast.chunk_eq 3 109 0).symm.trans (by decide +kernel)
private theorem w312At109Chunk01 : wChunk 3 109 1 = true := (Fast.chunk_eq 3 109 1).symm.trans (by decide +kernel)
private theorem w312At109Chunk02 : wChunk 3 109 2 = true := (Fast.chunk_eq 3 109 2).symm.trans (by decide +kernel)
private theorem w312At109Chunk03 : wChunk 3 109 3 = true := (Fast.chunk_eq 3 109 3).symm.trans (by decide +kernel)
private theorem w312At109 : (wTest 3) 109 = true := by
  change [0,1,2,3].all (wChunk 3 109) = true
  simp only [List.all_cons,List.all_nil,w312At109Chunk00,w312At109Chunk01,w312At109Chunk02,w312At109Chunk03,Bool.and_self]
private theorem w312At110Chunk00 : wChunk 3 110 0 = true := (Fast.chunk_eq 3 110 0).symm.trans (by decide +kernel)
private theorem w312At110Chunk01 : wChunk 3 110 1 = true := (Fast.chunk_eq 3 110 1).symm.trans (by decide +kernel)
private theorem w312At110Chunk02 : wChunk 3 110 2 = true := (Fast.chunk_eq 3 110 2).symm.trans (by decide +kernel)
private theorem w312At110Chunk03 : wChunk 3 110 3 = true := (Fast.chunk_eq 3 110 3).symm.trans (by decide +kernel)
private theorem w312At110 : (wTest 3) 110 = true := by
  change [0,1,2,3].all (wChunk 3 110) = true
  simp only [List.all_cons,List.all_nil,w312At110Chunk00,w312At110Chunk01,w312At110Chunk02,w312At110Chunk03,Bool.and_self]
private theorem w312At111Chunk00 : wChunk 3 111 0 = true := (Fast.chunk_eq 3 111 0).symm.trans (by decide +kernel)
private theorem w312At111Chunk01 : wChunk 3 111 1 = true := (Fast.chunk_eq 3 111 1).symm.trans (by decide +kernel)
private theorem w312At111Chunk02 : wChunk 3 111 2 = true := (Fast.chunk_eq 3 111 2).symm.trans (by decide +kernel)
private theorem w312At111Chunk03 : wChunk 3 111 3 = true := (Fast.chunk_eq 3 111 3).symm.trans (by decide +kernel)
private theorem w312At111 : (wTest 3) 111 = true := by
  change [0,1,2,3].all (wChunk 3 111) = true
  simp only [List.all_cons,List.all_nil,w312At111Chunk00,w312At111Chunk01,w312At111Chunk02,w312At111Chunk03,Bool.and_self]
private theorem w312At112Chunk00 : wChunk 3 112 0 = true := (Fast.chunk_eq 3 112 0).symm.trans (by decide +kernel)
private theorem w312At112Chunk01 : wChunk 3 112 1 = true := (Fast.chunk_eq 3 112 1).symm.trans (by decide +kernel)
private theorem w312At112Chunk02 : wChunk 3 112 2 = true := (Fast.chunk_eq 3 112 2).symm.trans (by decide +kernel)
private theorem w312At112Chunk03 : wChunk 3 112 3 = true := (Fast.chunk_eq 3 112 3).symm.trans (by decide +kernel)
private theorem w312At112 : (wTest 3) 112 = true := by
  change [0,1,2,3].all (wChunk 3 112) = true
  simp only [List.all_cons,List.all_nil,w312At112Chunk00,w312At112Chunk01,w312At112Chunk02,w312At112Chunk03,Bool.and_self]
private theorem w312At113Chunk00 : wChunk 3 113 0 = true := (Fast.chunk_eq 3 113 0).symm.trans (by decide +kernel)
private theorem w312At113Chunk01 : wChunk 3 113 1 = true := (Fast.chunk_eq 3 113 1).symm.trans (by decide +kernel)
private theorem w312At113Chunk02 : wChunk 3 113 2 = true := (Fast.chunk_eq 3 113 2).symm.trans (by decide +kernel)
private theorem w312At113Chunk03 : wChunk 3 113 3 = true := (Fast.chunk_eq 3 113 3).symm.trans (by decide +kernel)
private theorem w312At113 : (wTest 3) 113 = true := by
  change [0,1,2,3].all (wChunk 3 113) = true
  simp only [List.all_cons,List.all_nil,w312At113Chunk00,w312At113Chunk01,w312At113Chunk02,w312At113Chunk03,Bool.and_self]
private theorem w312At114Chunk00 : wChunk 3 114 0 = true := (Fast.chunk_eq 3 114 0).symm.trans (by decide +kernel)
private theorem w312At114Chunk01 : wChunk 3 114 1 = true := (Fast.chunk_eq 3 114 1).symm.trans (by decide +kernel)
private theorem w312At114Chunk02 : wChunk 3 114 2 = true := (Fast.chunk_eq 3 114 2).symm.trans (by decide +kernel)
private theorem w312At114Chunk03 : wChunk 3 114 3 = true := (Fast.chunk_eq 3 114 3).symm.trans (by decide +kernel)
private theorem w312At114 : (wTest 3) 114 = true := by
  change [0,1,2,3].all (wChunk 3 114) = true
  simp only [List.all_cons,List.all_nil,w312At114Chunk00,w312At114Chunk01,w312At114Chunk02,w312At114Chunk03,Bool.and_self]
private theorem w312At115Chunk00 : wChunk 3 115 0 = true := (Fast.chunk_eq 3 115 0).symm.trans (by decide +kernel)
private theorem w312At115Chunk01 : wChunk 3 115 1 = true := (Fast.chunk_eq 3 115 1).symm.trans (by decide +kernel)
private theorem w312At115Chunk02 : wChunk 3 115 2 = true := (Fast.chunk_eq 3 115 2).symm.trans (by decide +kernel)
private theorem w312At115Chunk03 : wChunk 3 115 3 = true := (Fast.chunk_eq 3 115 3).symm.trans (by decide +kernel)
private theorem w312At115 : (wTest 3) 115 = true := by
  change [0,1,2,3].all (wChunk 3 115) = true
  simp only [List.all_cons,List.all_nil,w312At115Chunk00,w312At115Chunk01,w312At115Chunk02,w312At115Chunk03,Bool.and_self]
private theorem w312At116Chunk00 : wChunk 3 116 0 = true := (Fast.chunk_eq 3 116 0).symm.trans (by decide +kernel)
private theorem w312At116Chunk01 : wChunk 3 116 1 = true := (Fast.chunk_eq 3 116 1).symm.trans (by decide +kernel)
private theorem w312At116Chunk02 : wChunk 3 116 2 = true := (Fast.chunk_eq 3 116 2).symm.trans (by decide +kernel)
private theorem w312At116Chunk03 : wChunk 3 116 3 = true := (Fast.chunk_eq 3 116 3).symm.trans (by decide +kernel)
private theorem w312At116 : (wTest 3) 116 = true := by
  change [0,1,2,3].all (wChunk 3 116) = true
  simp only [List.all_cons,List.all_nil,w312At116Chunk00,w312At116Chunk01,w312At116Chunk02,w312At116Chunk03,Bool.and_self]
theorem w312Pass : w312Ids.all (wTest 3) = true := by
  simp only [w312Ids,List.all_cons,List.all_nil,w312At108,w312At109,w312At110,w312At111,w312At112,w312At113,w312At114,w312At115,w312At116,Bool.and_self]

end Frankl.Certificate.Data
