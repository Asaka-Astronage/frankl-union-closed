module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w315Ids : List ℕ := [135,136,137,138,139,140]
private theorem w315At135Chunk00 : wChunk 3 135 0 = true := (Fast.chunk_eq 3 135 0).symm.trans (by decide +kernel)
private theorem w315At135 : (wTest 3) 135 = true := by
  change [0].all (wChunk 3 135) = true
  simp only [List.all_cons,List.all_nil,w315At135Chunk00,Bool.and_self]
private theorem w315At136Chunk00 : wChunk 3 136 0 = true := (Fast.chunk_eq 3 136 0).symm.trans (by decide +kernel)
private theorem w315At136 : (wTest 3) 136 = true := by
  change [0].all (wChunk 3 136) = true
  simp only [List.all_cons,List.all_nil,w315At136Chunk00,Bool.and_self]
private theorem w315At137Chunk00 : wChunk 3 137 0 = true := (Fast.chunk_eq 3 137 0).symm.trans (by decide +kernel)
private theorem w315At137 : (wTest 3) 137 = true := by
  change [0].all (wChunk 3 137) = true
  simp only [List.all_cons,List.all_nil,w315At137Chunk00,Bool.and_self]
private theorem w315At138Chunk00 : wChunk 3 138 0 = true := (Fast.chunk_eq 3 138 0).symm.trans (by decide +kernel)
private theorem w315At138 : (wTest 3) 138 = true := by
  change [0].all (wChunk 3 138) = true
  simp only [List.all_cons,List.all_nil,w315At138Chunk00,Bool.and_self]
private theorem w315At139Chunk00 : wChunk 3 139 0 = true := (Fast.chunk_eq 3 139 0).symm.trans (by decide +kernel)
private theorem w315At139 : (wTest 3) 139 = true := by
  change [0].all (wChunk 3 139) = true
  simp only [List.all_cons,List.all_nil,w315At139Chunk00,Bool.and_self]
private theorem w315At140Chunk00 : wChunk 3 140 0 = true := (Fast.chunk_eq 3 140 0).symm.trans (by decide +kernel)
private theorem w315At140 : (wTest 3) 140 = true := by
  change [0].all (wChunk 3 140) = true
  simp only [List.all_cons,List.all_nil,w315At140Chunk00,Bool.and_self]
theorem w315Pass : w315Ids.all (wTest 3) = true := by
  simp only [w315Ids,List.all_cons,List.all_nil,w315At135,w315At136,w315At137,w315At138,w315At139,w315At140,Bool.and_self]

end Frankl.Certificate.Data
