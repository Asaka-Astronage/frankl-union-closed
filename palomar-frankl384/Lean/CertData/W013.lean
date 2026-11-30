module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w013Ids : List ℕ := [117,118,119,120,121,122,123,124,125]
private theorem w013At117Chunk00 : wChunk 0 117 0 = true := (Fast.chunk_eq 0 117 0).symm.trans (by decide +kernel)
private theorem w013At117Chunk01 : wChunk 0 117 1 = true := (Fast.chunk_eq 0 117 1).symm.trans (by decide +kernel)
private theorem w013At117Chunk02 : wChunk 0 117 2 = true := (Fast.chunk_eq 0 117 2).symm.trans (by decide +kernel)
private theorem w013At117 : (wTest 0) 117 = true := by
  change [0,1,2].all (wChunk 0 117) = true
  simp only [List.all_cons,List.all_nil,w013At117Chunk00,w013At117Chunk01,w013At117Chunk02,Bool.and_self]
private theorem w013At118Chunk00 : wChunk 0 118 0 = true := (Fast.chunk_eq 0 118 0).symm.trans (by decide +kernel)
private theorem w013At118Chunk01 : wChunk 0 118 1 = true := (Fast.chunk_eq 0 118 1).symm.trans (by decide +kernel)
private theorem w013At118Chunk02 : wChunk 0 118 2 = true := (Fast.chunk_eq 0 118 2).symm.trans (by decide +kernel)
private theorem w013At118 : (wTest 0) 118 = true := by
  change [0,1,2].all (wChunk 0 118) = true
  simp only [List.all_cons,List.all_nil,w013At118Chunk00,w013At118Chunk01,w013At118Chunk02,Bool.and_self]
private theorem w013At119Chunk00 : wChunk 0 119 0 = true := (Fast.chunk_eq 0 119 0).symm.trans (by decide +kernel)
private theorem w013At119Chunk01 : wChunk 0 119 1 = true := (Fast.chunk_eq 0 119 1).symm.trans (by decide +kernel)
private theorem w013At119Chunk02 : wChunk 0 119 2 = true := (Fast.chunk_eq 0 119 2).symm.trans (by decide +kernel)
private theorem w013At119 : (wTest 0) 119 = true := by
  change [0,1,2].all (wChunk 0 119) = true
  simp only [List.all_cons,List.all_nil,w013At119Chunk00,w013At119Chunk01,w013At119Chunk02,Bool.and_self]
private theorem w013At120Chunk00 : wChunk 0 120 0 = true := (Fast.chunk_eq 0 120 0).symm.trans (by decide +kernel)
private theorem w013At120Chunk01 : wChunk 0 120 1 = true := (Fast.chunk_eq 0 120 1).symm.trans (by decide +kernel)
private theorem w013At120Chunk02 : wChunk 0 120 2 = true := (Fast.chunk_eq 0 120 2).symm.trans (by decide +kernel)
private theorem w013At120 : (wTest 0) 120 = true := by
  change [0,1,2].all (wChunk 0 120) = true
  simp only [List.all_cons,List.all_nil,w013At120Chunk00,w013At120Chunk01,w013At120Chunk02,Bool.and_self]
private theorem w013At121Chunk00 : wChunk 0 121 0 = true := (Fast.chunk_eq 0 121 0).symm.trans (by decide +kernel)
private theorem w013At121Chunk01 : wChunk 0 121 1 = true := (Fast.chunk_eq 0 121 1).symm.trans (by decide +kernel)
private theorem w013At121Chunk02 : wChunk 0 121 2 = true := (Fast.chunk_eq 0 121 2).symm.trans (by decide +kernel)
private theorem w013At121 : (wTest 0) 121 = true := by
  change [0,1,2].all (wChunk 0 121) = true
  simp only [List.all_cons,List.all_nil,w013At121Chunk00,w013At121Chunk01,w013At121Chunk02,Bool.and_self]
private theorem w013At122Chunk00 : wChunk 0 122 0 = true := (Fast.chunk_eq 0 122 0).symm.trans (by decide +kernel)
private theorem w013At122Chunk01 : wChunk 0 122 1 = true := (Fast.chunk_eq 0 122 1).symm.trans (by decide +kernel)
private theorem w013At122Chunk02 : wChunk 0 122 2 = true := (Fast.chunk_eq 0 122 2).symm.trans (by decide +kernel)
private theorem w013At122 : (wTest 0) 122 = true := by
  change [0,1,2].all (wChunk 0 122) = true
  simp only [List.all_cons,List.all_nil,w013At122Chunk00,w013At122Chunk01,w013At122Chunk02,Bool.and_self]
private theorem w013At123Chunk00 : wChunk 0 123 0 = true := (Fast.chunk_eq 0 123 0).symm.trans (by decide +kernel)
private theorem w013At123Chunk01 : wChunk 0 123 1 = true := (Fast.chunk_eq 0 123 1).symm.trans (by decide +kernel)
private theorem w013At123Chunk02 : wChunk 0 123 2 = true := (Fast.chunk_eq 0 123 2).symm.trans (by decide +kernel)
private theorem w013At123 : (wTest 0) 123 = true := by
  change [0,1,2].all (wChunk 0 123) = true
  simp only [List.all_cons,List.all_nil,w013At123Chunk00,w013At123Chunk01,w013At123Chunk02,Bool.and_self]
private theorem w013At124Chunk00 : wChunk 0 124 0 = true := (Fast.chunk_eq 0 124 0).symm.trans (by decide +kernel)
private theorem w013At124Chunk01 : wChunk 0 124 1 = true := (Fast.chunk_eq 0 124 1).symm.trans (by decide +kernel)
private theorem w013At124Chunk02 : wChunk 0 124 2 = true := (Fast.chunk_eq 0 124 2).symm.trans (by decide +kernel)
private theorem w013At124 : (wTest 0) 124 = true := by
  change [0,1,2].all (wChunk 0 124) = true
  simp only [List.all_cons,List.all_nil,w013At124Chunk00,w013At124Chunk01,w013At124Chunk02,Bool.and_self]
private theorem w013At125Chunk00 : wChunk 0 125 0 = true := (Fast.chunk_eq 0 125 0).symm.trans (by decide +kernel)
private theorem w013At125Chunk01 : wChunk 0 125 1 = true := (Fast.chunk_eq 0 125 1).symm.trans (by decide +kernel)
private theorem w013At125 : (wTest 0) 125 = true := by
  change [0,1].all (wChunk 0 125) = true
  simp only [List.all_cons,List.all_nil,w013At125Chunk00,w013At125Chunk01,Bool.and_self]
theorem w013Pass : w013Ids.all (wTest 0) = true := by
  simp only [w013Ids,List.all_cons,List.all_nil,w013At117,w013At118,w013At119,w013At120,w013At121,w013At122,w013At123,w013At124,w013At125,Bool.and_self]

end Frankl.Certificate.Data
