module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w212Ids : List ℕ := [108,109,110,111,112,113,114,115,116]
private theorem w212At108Chunk00 : wChunk 2 108 0 = true := (Fast.chunk_eq 2 108 0).symm.trans (by decide +kernel)
private theorem w212At108Chunk01 : wChunk 2 108 1 = true := (Fast.chunk_eq 2 108 1).symm.trans (by decide +kernel)
private theorem w212At108Chunk02 : wChunk 2 108 2 = true := (Fast.chunk_eq 2 108 2).symm.trans (by decide +kernel)
private theorem w212At108Chunk03 : wChunk 2 108 3 = true := (Fast.chunk_eq 2 108 3).symm.trans (by decide +kernel)
private theorem w212At108Chunk04 : wChunk 2 108 4 = true := (Fast.chunk_eq 2 108 4).symm.trans (by decide +kernel)
private theorem w212At108 : (wTest 2) 108 = true := by
  change [0,1,2,3,4].all (wChunk 2 108) = true
  simp only [List.all_cons,List.all_nil,w212At108Chunk00,w212At108Chunk01,w212At108Chunk02,w212At108Chunk03,w212At108Chunk04,Bool.and_self]
private theorem w212At109Chunk00 : wChunk 2 109 0 = true := (Fast.chunk_eq 2 109 0).symm.trans (by decide +kernel)
private theorem w212At109Chunk01 : wChunk 2 109 1 = true := (Fast.chunk_eq 2 109 1).symm.trans (by decide +kernel)
private theorem w212At109Chunk02 : wChunk 2 109 2 = true := (Fast.chunk_eq 2 109 2).symm.trans (by decide +kernel)
private theorem w212At109Chunk03 : wChunk 2 109 3 = true := (Fast.chunk_eq 2 109 3).symm.trans (by decide +kernel)
private theorem w212At109 : (wTest 2) 109 = true := by
  change [0,1,2,3].all (wChunk 2 109) = true
  simp only [List.all_cons,List.all_nil,w212At109Chunk00,w212At109Chunk01,w212At109Chunk02,w212At109Chunk03,Bool.and_self]
private theorem w212At110Chunk00 : wChunk 2 110 0 = true := (Fast.chunk_eq 2 110 0).symm.trans (by decide +kernel)
private theorem w212At110Chunk01 : wChunk 2 110 1 = true := (Fast.chunk_eq 2 110 1).symm.trans (by decide +kernel)
private theorem w212At110Chunk02 : wChunk 2 110 2 = true := (Fast.chunk_eq 2 110 2).symm.trans (by decide +kernel)
private theorem w212At110Chunk03 : wChunk 2 110 3 = true := (Fast.chunk_eq 2 110 3).symm.trans (by decide +kernel)
private theorem w212At110 : (wTest 2) 110 = true := by
  change [0,1,2,3].all (wChunk 2 110) = true
  simp only [List.all_cons,List.all_nil,w212At110Chunk00,w212At110Chunk01,w212At110Chunk02,w212At110Chunk03,Bool.and_self]
private theorem w212At111Chunk00 : wChunk 2 111 0 = true := (Fast.chunk_eq 2 111 0).symm.trans (by decide +kernel)
private theorem w212At111Chunk01 : wChunk 2 111 1 = true := (Fast.chunk_eq 2 111 1).symm.trans (by decide +kernel)
private theorem w212At111Chunk02 : wChunk 2 111 2 = true := (Fast.chunk_eq 2 111 2).symm.trans (by decide +kernel)
private theorem w212At111Chunk03 : wChunk 2 111 3 = true := (Fast.chunk_eq 2 111 3).symm.trans (by decide +kernel)
private theorem w212At111 : (wTest 2) 111 = true := by
  change [0,1,2,3].all (wChunk 2 111) = true
  simp only [List.all_cons,List.all_nil,w212At111Chunk00,w212At111Chunk01,w212At111Chunk02,w212At111Chunk03,Bool.and_self]
private theorem w212At112Chunk00 : wChunk 2 112 0 = true := (Fast.chunk_eq 2 112 0).symm.trans (by decide +kernel)
private theorem w212At112Chunk01 : wChunk 2 112 1 = true := (Fast.chunk_eq 2 112 1).symm.trans (by decide +kernel)
private theorem w212At112Chunk02 : wChunk 2 112 2 = true := (Fast.chunk_eq 2 112 2).symm.trans (by decide +kernel)
private theorem w212At112Chunk03 : wChunk 2 112 3 = true := (Fast.chunk_eq 2 112 3).symm.trans (by decide +kernel)
private theorem w212At112 : (wTest 2) 112 = true := by
  change [0,1,2,3].all (wChunk 2 112) = true
  simp only [List.all_cons,List.all_nil,w212At112Chunk00,w212At112Chunk01,w212At112Chunk02,w212At112Chunk03,Bool.and_self]
private theorem w212At113Chunk00 : wChunk 2 113 0 = true := (Fast.chunk_eq 2 113 0).symm.trans (by decide +kernel)
private theorem w212At113Chunk01 : wChunk 2 113 1 = true := (Fast.chunk_eq 2 113 1).symm.trans (by decide +kernel)
private theorem w212At113Chunk02 : wChunk 2 113 2 = true := (Fast.chunk_eq 2 113 2).symm.trans (by decide +kernel)
private theorem w212At113Chunk03 : wChunk 2 113 3 = true := (Fast.chunk_eq 2 113 3).symm.trans (by decide +kernel)
private theorem w212At113 : (wTest 2) 113 = true := by
  change [0,1,2,3].all (wChunk 2 113) = true
  simp only [List.all_cons,List.all_nil,w212At113Chunk00,w212At113Chunk01,w212At113Chunk02,w212At113Chunk03,Bool.and_self]
private theorem w212At114Chunk00 : wChunk 2 114 0 = true := (Fast.chunk_eq 2 114 0).symm.trans (by decide +kernel)
private theorem w212At114Chunk01 : wChunk 2 114 1 = true := (Fast.chunk_eq 2 114 1).symm.trans (by decide +kernel)
private theorem w212At114Chunk02 : wChunk 2 114 2 = true := (Fast.chunk_eq 2 114 2).symm.trans (by decide +kernel)
private theorem w212At114Chunk03 : wChunk 2 114 3 = true := (Fast.chunk_eq 2 114 3).symm.trans (by decide +kernel)
private theorem w212At114 : (wTest 2) 114 = true := by
  change [0,1,2,3].all (wChunk 2 114) = true
  simp only [List.all_cons,List.all_nil,w212At114Chunk00,w212At114Chunk01,w212At114Chunk02,w212At114Chunk03,Bool.and_self]
private theorem w212At115Chunk00 : wChunk 2 115 0 = true := (Fast.chunk_eq 2 115 0).symm.trans (by decide +kernel)
private theorem w212At115Chunk01 : wChunk 2 115 1 = true := (Fast.chunk_eq 2 115 1).symm.trans (by decide +kernel)
private theorem w212At115Chunk02 : wChunk 2 115 2 = true := (Fast.chunk_eq 2 115 2).symm.trans (by decide +kernel)
private theorem w212At115Chunk03 : wChunk 2 115 3 = true := (Fast.chunk_eq 2 115 3).symm.trans (by decide +kernel)
private theorem w212At115 : (wTest 2) 115 = true := by
  change [0,1,2,3].all (wChunk 2 115) = true
  simp only [List.all_cons,List.all_nil,w212At115Chunk00,w212At115Chunk01,w212At115Chunk02,w212At115Chunk03,Bool.and_self]
private theorem w212At116Chunk00 : wChunk 2 116 0 = true := (Fast.chunk_eq 2 116 0).symm.trans (by decide +kernel)
private theorem w212At116Chunk01 : wChunk 2 116 1 = true := (Fast.chunk_eq 2 116 1).symm.trans (by decide +kernel)
private theorem w212At116Chunk02 : wChunk 2 116 2 = true := (Fast.chunk_eq 2 116 2).symm.trans (by decide +kernel)
private theorem w212At116Chunk03 : wChunk 2 116 3 = true := (Fast.chunk_eq 2 116 3).symm.trans (by decide +kernel)
private theorem w212At116 : (wTest 2) 116 = true := by
  change [0,1,2,3].all (wChunk 2 116) = true
  simp only [List.all_cons,List.all_nil,w212At116Chunk00,w212At116Chunk01,w212At116Chunk02,w212At116Chunk03,Bool.and_self]
theorem w212Pass : w212Ids.all (wTest 2) = true := by
  simp only [w212Ids,List.all_cons,List.all_nil,w212At108,w212At109,w212At110,w212At111,w212At112,w212At113,w212At114,w212At115,w212At116,Bool.and_self]

end Frankl.Certificate.Data
