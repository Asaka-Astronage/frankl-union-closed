module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w113Ids : List ℕ := [117,118,119,120,121,122,123,124,125]
private theorem w113At117Chunk00 : wChunk 1 117 0 = true := (Fast.chunk_eq 1 117 0).symm.trans (by decide +kernel)
private theorem w113At117Chunk01 : wChunk 1 117 1 = true := (Fast.chunk_eq 1 117 1).symm.trans (by decide +kernel)
private theorem w113At117Chunk02 : wChunk 1 117 2 = true := (Fast.chunk_eq 1 117 2).symm.trans (by decide +kernel)
private theorem w113At117 : (wTest 1) 117 = true := by
  change [0,1,2].all (wChunk 1 117) = true
  simp only [List.all_cons,List.all_nil,w113At117Chunk00,w113At117Chunk01,w113At117Chunk02,Bool.and_self]
private theorem w113At118Chunk00 : wChunk 1 118 0 = true := (Fast.chunk_eq 1 118 0).symm.trans (by decide +kernel)
private theorem w113At118Chunk01 : wChunk 1 118 1 = true := (Fast.chunk_eq 1 118 1).symm.trans (by decide +kernel)
private theorem w113At118Chunk02 : wChunk 1 118 2 = true := (Fast.chunk_eq 1 118 2).symm.trans (by decide +kernel)
private theorem w113At118 : (wTest 1) 118 = true := by
  change [0,1,2].all (wChunk 1 118) = true
  simp only [List.all_cons,List.all_nil,w113At118Chunk00,w113At118Chunk01,w113At118Chunk02,Bool.and_self]
private theorem w113At119Chunk00 : wChunk 1 119 0 = true := (Fast.chunk_eq 1 119 0).symm.trans (by decide +kernel)
private theorem w113At119Chunk01 : wChunk 1 119 1 = true := (Fast.chunk_eq 1 119 1).symm.trans (by decide +kernel)
private theorem w113At119Chunk02 : wChunk 1 119 2 = true := (Fast.chunk_eq 1 119 2).symm.trans (by decide +kernel)
private theorem w113At119 : (wTest 1) 119 = true := by
  change [0,1,2].all (wChunk 1 119) = true
  simp only [List.all_cons,List.all_nil,w113At119Chunk00,w113At119Chunk01,w113At119Chunk02,Bool.and_self]
private theorem w113At120Chunk00 : wChunk 1 120 0 = true := (Fast.chunk_eq 1 120 0).symm.trans (by decide +kernel)
private theorem w113At120Chunk01 : wChunk 1 120 1 = true := (Fast.chunk_eq 1 120 1).symm.trans (by decide +kernel)
private theorem w113At120Chunk02 : wChunk 1 120 2 = true := (Fast.chunk_eq 1 120 2).symm.trans (by decide +kernel)
private theorem w113At120 : (wTest 1) 120 = true := by
  change [0,1,2].all (wChunk 1 120) = true
  simp only [List.all_cons,List.all_nil,w113At120Chunk00,w113At120Chunk01,w113At120Chunk02,Bool.and_self]
private theorem w113At121Chunk00 : wChunk 1 121 0 = true := (Fast.chunk_eq 1 121 0).symm.trans (by decide +kernel)
private theorem w113At121Chunk01 : wChunk 1 121 1 = true := (Fast.chunk_eq 1 121 1).symm.trans (by decide +kernel)
private theorem w113At121Chunk02 : wChunk 1 121 2 = true := (Fast.chunk_eq 1 121 2).symm.trans (by decide +kernel)
private theorem w113At121 : (wTest 1) 121 = true := by
  change [0,1,2].all (wChunk 1 121) = true
  simp only [List.all_cons,List.all_nil,w113At121Chunk00,w113At121Chunk01,w113At121Chunk02,Bool.and_self]
private theorem w113At122Chunk00 : wChunk 1 122 0 = true := (Fast.chunk_eq 1 122 0).symm.trans (by decide +kernel)
private theorem w113At122Chunk01 : wChunk 1 122 1 = true := (Fast.chunk_eq 1 122 1).symm.trans (by decide +kernel)
private theorem w113At122Chunk02 : wChunk 1 122 2 = true := (Fast.chunk_eq 1 122 2).symm.trans (by decide +kernel)
private theorem w113At122 : (wTest 1) 122 = true := by
  change [0,1,2].all (wChunk 1 122) = true
  simp only [List.all_cons,List.all_nil,w113At122Chunk00,w113At122Chunk01,w113At122Chunk02,Bool.and_self]
private theorem w113At123Chunk00 : wChunk 1 123 0 = true := (Fast.chunk_eq 1 123 0).symm.trans (by decide +kernel)
private theorem w113At123Chunk01 : wChunk 1 123 1 = true := (Fast.chunk_eq 1 123 1).symm.trans (by decide +kernel)
private theorem w113At123Chunk02 : wChunk 1 123 2 = true := (Fast.chunk_eq 1 123 2).symm.trans (by decide +kernel)
private theorem w113At123 : (wTest 1) 123 = true := by
  change [0,1,2].all (wChunk 1 123) = true
  simp only [List.all_cons,List.all_nil,w113At123Chunk00,w113At123Chunk01,w113At123Chunk02,Bool.and_self]
private theorem w113At124Chunk00 : wChunk 1 124 0 = true := (Fast.chunk_eq 1 124 0).symm.trans (by decide +kernel)
private theorem w113At124Chunk01 : wChunk 1 124 1 = true := (Fast.chunk_eq 1 124 1).symm.trans (by decide +kernel)
private theorem w113At124Chunk02 : wChunk 1 124 2 = true := (Fast.chunk_eq 1 124 2).symm.trans (by decide +kernel)
private theorem w113At124 : (wTest 1) 124 = true := by
  change [0,1,2].all (wChunk 1 124) = true
  simp only [List.all_cons,List.all_nil,w113At124Chunk00,w113At124Chunk01,w113At124Chunk02,Bool.and_self]
private theorem w113At125Chunk00 : wChunk 1 125 0 = true := (Fast.chunk_eq 1 125 0).symm.trans (by decide +kernel)
private theorem w113At125Chunk01 : wChunk 1 125 1 = true := (Fast.chunk_eq 1 125 1).symm.trans (by decide +kernel)
private theorem w113At125 : (wTest 1) 125 = true := by
  change [0,1].all (wChunk 1 125) = true
  simp only [List.all_cons,List.all_nil,w113At125Chunk00,w113At125Chunk01,Bool.and_self]
theorem w113Pass : w113Ids.all (wTest 1) = true := by
  simp only [w113Ids,List.all_cons,List.all_nil,w113At117,w113At118,w113At119,w113At120,w113At121,w113At122,w113At123,w113At124,w113At125,Bool.and_self]

end Frankl.Certificate.Data
