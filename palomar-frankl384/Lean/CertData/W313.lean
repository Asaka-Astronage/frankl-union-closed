module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w313Ids : List ℕ := [117,118,119,120,121,122,123,124,125]
private theorem w313At117Chunk00 : wChunk 3 117 0 = true := (Fast.chunk_eq 3 117 0).symm.trans (by decide +kernel)
private theorem w313At117Chunk01 : wChunk 3 117 1 = true := (Fast.chunk_eq 3 117 1).symm.trans (by decide +kernel)
private theorem w313At117Chunk02 : wChunk 3 117 2 = true := (Fast.chunk_eq 3 117 2).symm.trans (by decide +kernel)
private theorem w313At117 : (wTest 3) 117 = true := by
  change [0,1,2].all (wChunk 3 117) = true
  simp only [List.all_cons,List.all_nil,w313At117Chunk00,w313At117Chunk01,w313At117Chunk02,Bool.and_self]
private theorem w313At118Chunk00 : wChunk 3 118 0 = true := (Fast.chunk_eq 3 118 0).symm.trans (by decide +kernel)
private theorem w313At118Chunk01 : wChunk 3 118 1 = true := (Fast.chunk_eq 3 118 1).symm.trans (by decide +kernel)
private theorem w313At118Chunk02 : wChunk 3 118 2 = true := (Fast.chunk_eq 3 118 2).symm.trans (by decide +kernel)
private theorem w313At118 : (wTest 3) 118 = true := by
  change [0,1,2].all (wChunk 3 118) = true
  simp only [List.all_cons,List.all_nil,w313At118Chunk00,w313At118Chunk01,w313At118Chunk02,Bool.and_self]
private theorem w313At119Chunk00 : wChunk 3 119 0 = true := (Fast.chunk_eq 3 119 0).symm.trans (by decide +kernel)
private theorem w313At119Chunk01 : wChunk 3 119 1 = true := (Fast.chunk_eq 3 119 1).symm.trans (by decide +kernel)
private theorem w313At119Chunk02 : wChunk 3 119 2 = true := (Fast.chunk_eq 3 119 2).symm.trans (by decide +kernel)
private theorem w313At119 : (wTest 3) 119 = true := by
  change [0,1,2].all (wChunk 3 119) = true
  simp only [List.all_cons,List.all_nil,w313At119Chunk00,w313At119Chunk01,w313At119Chunk02,Bool.and_self]
private theorem w313At120Chunk00 : wChunk 3 120 0 = true := (Fast.chunk_eq 3 120 0).symm.trans (by decide +kernel)
private theorem w313At120Chunk01 : wChunk 3 120 1 = true := (Fast.chunk_eq 3 120 1).symm.trans (by decide +kernel)
private theorem w313At120Chunk02 : wChunk 3 120 2 = true := (Fast.chunk_eq 3 120 2).symm.trans (by decide +kernel)
private theorem w313At120 : (wTest 3) 120 = true := by
  change [0,1,2].all (wChunk 3 120) = true
  simp only [List.all_cons,List.all_nil,w313At120Chunk00,w313At120Chunk01,w313At120Chunk02,Bool.and_self]
private theorem w313At121Chunk00 : wChunk 3 121 0 = true := (Fast.chunk_eq 3 121 0).symm.trans (by decide +kernel)
private theorem w313At121Chunk01 : wChunk 3 121 1 = true := (Fast.chunk_eq 3 121 1).symm.trans (by decide +kernel)
private theorem w313At121Chunk02 : wChunk 3 121 2 = true := (Fast.chunk_eq 3 121 2).symm.trans (by decide +kernel)
private theorem w313At121 : (wTest 3) 121 = true := by
  change [0,1,2].all (wChunk 3 121) = true
  simp only [List.all_cons,List.all_nil,w313At121Chunk00,w313At121Chunk01,w313At121Chunk02,Bool.and_self]
private theorem w313At122Chunk00 : wChunk 3 122 0 = true := (Fast.chunk_eq 3 122 0).symm.trans (by decide +kernel)
private theorem w313At122Chunk01 : wChunk 3 122 1 = true := (Fast.chunk_eq 3 122 1).symm.trans (by decide +kernel)
private theorem w313At122Chunk02 : wChunk 3 122 2 = true := (Fast.chunk_eq 3 122 2).symm.trans (by decide +kernel)
private theorem w313At122 : (wTest 3) 122 = true := by
  change [0,1,2].all (wChunk 3 122) = true
  simp only [List.all_cons,List.all_nil,w313At122Chunk00,w313At122Chunk01,w313At122Chunk02,Bool.and_self]
private theorem w313At123Chunk00 : wChunk 3 123 0 = true := (Fast.chunk_eq 3 123 0).symm.trans (by decide +kernel)
private theorem w313At123Chunk01 : wChunk 3 123 1 = true := (Fast.chunk_eq 3 123 1).symm.trans (by decide +kernel)
private theorem w313At123Chunk02 : wChunk 3 123 2 = true := (Fast.chunk_eq 3 123 2).symm.trans (by decide +kernel)
private theorem w313At123 : (wTest 3) 123 = true := by
  change [0,1,2].all (wChunk 3 123) = true
  simp only [List.all_cons,List.all_nil,w313At123Chunk00,w313At123Chunk01,w313At123Chunk02,Bool.and_self]
private theorem w313At124Chunk00 : wChunk 3 124 0 = true := (Fast.chunk_eq 3 124 0).symm.trans (by decide +kernel)
private theorem w313At124Chunk01 : wChunk 3 124 1 = true := (Fast.chunk_eq 3 124 1).symm.trans (by decide +kernel)
private theorem w313At124Chunk02 : wChunk 3 124 2 = true := (Fast.chunk_eq 3 124 2).symm.trans (by decide +kernel)
private theorem w313At124 : (wTest 3) 124 = true := by
  change [0,1,2].all (wChunk 3 124) = true
  simp only [List.all_cons,List.all_nil,w313At124Chunk00,w313At124Chunk01,w313At124Chunk02,Bool.and_self]
private theorem w313At125Chunk00 : wChunk 3 125 0 = true := (Fast.chunk_eq 3 125 0).symm.trans (by decide +kernel)
private theorem w313At125Chunk01 : wChunk 3 125 1 = true := (Fast.chunk_eq 3 125 1).symm.trans (by decide +kernel)
private theorem w313At125 : (wTest 3) 125 = true := by
  change [0,1].all (wChunk 3 125) = true
  simp only [List.all_cons,List.all_nil,w313At125Chunk00,w313At125Chunk01,Bool.and_self]
theorem w313Pass : w313Ids.all (wTest 3) = true := by
  simp only [w313Ids,List.all_cons,List.all_nil,w313At117,w313At118,w313At119,w313At120,w313At121,w313At122,w313At123,w313At124,w313At125,Bool.and_self]

end Frankl.Certificate.Data
