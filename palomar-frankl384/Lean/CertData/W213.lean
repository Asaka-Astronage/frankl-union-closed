module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w213Ids : List ℕ := [117,118,119,120,121,122,123,124,125]
private theorem w213At117Chunk00 : wChunk 2 117 0 = true := (Fast.chunk_eq 2 117 0).symm.trans (by decide +kernel)
private theorem w213At117Chunk01 : wChunk 2 117 1 = true := (Fast.chunk_eq 2 117 1).symm.trans (by decide +kernel)
private theorem w213At117Chunk02 : wChunk 2 117 2 = true := (Fast.chunk_eq 2 117 2).symm.trans (by decide +kernel)
private theorem w213At117 : (wTest 2) 117 = true := by
  change [0,1,2].all (wChunk 2 117) = true
  simp only [List.all_cons,List.all_nil,w213At117Chunk00,w213At117Chunk01,w213At117Chunk02,Bool.and_self]
private theorem w213At118Chunk00 : wChunk 2 118 0 = true := (Fast.chunk_eq 2 118 0).symm.trans (by decide +kernel)
private theorem w213At118Chunk01 : wChunk 2 118 1 = true := (Fast.chunk_eq 2 118 1).symm.trans (by decide +kernel)
private theorem w213At118Chunk02 : wChunk 2 118 2 = true := (Fast.chunk_eq 2 118 2).symm.trans (by decide +kernel)
private theorem w213At118 : (wTest 2) 118 = true := by
  change [0,1,2].all (wChunk 2 118) = true
  simp only [List.all_cons,List.all_nil,w213At118Chunk00,w213At118Chunk01,w213At118Chunk02,Bool.and_self]
private theorem w213At119Chunk00 : wChunk 2 119 0 = true := (Fast.chunk_eq 2 119 0).symm.trans (by decide +kernel)
private theorem w213At119Chunk01 : wChunk 2 119 1 = true := (Fast.chunk_eq 2 119 1).symm.trans (by decide +kernel)
private theorem w213At119Chunk02 : wChunk 2 119 2 = true := (Fast.chunk_eq 2 119 2).symm.trans (by decide +kernel)
private theorem w213At119 : (wTest 2) 119 = true := by
  change [0,1,2].all (wChunk 2 119) = true
  simp only [List.all_cons,List.all_nil,w213At119Chunk00,w213At119Chunk01,w213At119Chunk02,Bool.and_self]
private theorem w213At120Chunk00 : wChunk 2 120 0 = true := (Fast.chunk_eq 2 120 0).symm.trans (by decide +kernel)
private theorem w213At120Chunk01 : wChunk 2 120 1 = true := (Fast.chunk_eq 2 120 1).symm.trans (by decide +kernel)
private theorem w213At120Chunk02 : wChunk 2 120 2 = true := (Fast.chunk_eq 2 120 2).symm.trans (by decide +kernel)
private theorem w213At120 : (wTest 2) 120 = true := by
  change [0,1,2].all (wChunk 2 120) = true
  simp only [List.all_cons,List.all_nil,w213At120Chunk00,w213At120Chunk01,w213At120Chunk02,Bool.and_self]
private theorem w213At121Chunk00 : wChunk 2 121 0 = true := (Fast.chunk_eq 2 121 0).symm.trans (by decide +kernel)
private theorem w213At121Chunk01 : wChunk 2 121 1 = true := (Fast.chunk_eq 2 121 1).symm.trans (by decide +kernel)
private theorem w213At121Chunk02 : wChunk 2 121 2 = true := (Fast.chunk_eq 2 121 2).symm.trans (by decide +kernel)
private theorem w213At121 : (wTest 2) 121 = true := by
  change [0,1,2].all (wChunk 2 121) = true
  simp only [List.all_cons,List.all_nil,w213At121Chunk00,w213At121Chunk01,w213At121Chunk02,Bool.and_self]
private theorem w213At122Chunk00 : wChunk 2 122 0 = true := (Fast.chunk_eq 2 122 0).symm.trans (by decide +kernel)
private theorem w213At122Chunk01 : wChunk 2 122 1 = true := (Fast.chunk_eq 2 122 1).symm.trans (by decide +kernel)
private theorem w213At122Chunk02 : wChunk 2 122 2 = true := (Fast.chunk_eq 2 122 2).symm.trans (by decide +kernel)
private theorem w213At122 : (wTest 2) 122 = true := by
  change [0,1,2].all (wChunk 2 122) = true
  simp only [List.all_cons,List.all_nil,w213At122Chunk00,w213At122Chunk01,w213At122Chunk02,Bool.and_self]
private theorem w213At123Chunk00 : wChunk 2 123 0 = true := (Fast.chunk_eq 2 123 0).symm.trans (by decide +kernel)
private theorem w213At123Chunk01 : wChunk 2 123 1 = true := (Fast.chunk_eq 2 123 1).symm.trans (by decide +kernel)
private theorem w213At123Chunk02 : wChunk 2 123 2 = true := (Fast.chunk_eq 2 123 2).symm.trans (by decide +kernel)
private theorem w213At123 : (wTest 2) 123 = true := by
  change [0,1,2].all (wChunk 2 123) = true
  simp only [List.all_cons,List.all_nil,w213At123Chunk00,w213At123Chunk01,w213At123Chunk02,Bool.and_self]
private theorem w213At124Chunk00 : wChunk 2 124 0 = true := (Fast.chunk_eq 2 124 0).symm.trans (by decide +kernel)
private theorem w213At124Chunk01 : wChunk 2 124 1 = true := (Fast.chunk_eq 2 124 1).symm.trans (by decide +kernel)
private theorem w213At124Chunk02 : wChunk 2 124 2 = true := (Fast.chunk_eq 2 124 2).symm.trans (by decide +kernel)
private theorem w213At124 : (wTest 2) 124 = true := by
  change [0,1,2].all (wChunk 2 124) = true
  simp only [List.all_cons,List.all_nil,w213At124Chunk00,w213At124Chunk01,w213At124Chunk02,Bool.and_self]
private theorem w213At125Chunk00 : wChunk 2 125 0 = true := (Fast.chunk_eq 2 125 0).symm.trans (by decide +kernel)
private theorem w213At125Chunk01 : wChunk 2 125 1 = true := (Fast.chunk_eq 2 125 1).symm.trans (by decide +kernel)
private theorem w213At125 : (wTest 2) 125 = true := by
  change [0,1].all (wChunk 2 125) = true
  simp only [List.all_cons,List.all_nil,w213At125Chunk00,w213At125Chunk01,Bool.and_self]
theorem w213Pass : w213Ids.all (wTest 2) = true := by
  simp only [w213Ids,List.all_cons,List.all_nil,w213At117,w213At118,w213At119,w213At120,w213At121,w213At122,w213At123,w213At124,w213At125,Bool.and_self]

end Frankl.Certificate.Data
