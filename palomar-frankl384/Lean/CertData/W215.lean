module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w215Ids : List ℕ := [135,136,137,138,139,140]
private theorem w215At135Chunk00 : wChunk 2 135 0 = true := (Fast.chunk_eq 2 135 0).symm.trans (by decide +kernel)
private theorem w215At135 : (wTest 2) 135 = true := by
  change [0].all (wChunk 2 135) = true
  simp only [List.all_cons,List.all_nil,w215At135Chunk00,Bool.and_self]
private theorem w215At136Chunk00 : wChunk 2 136 0 = true := (Fast.chunk_eq 2 136 0).symm.trans (by decide +kernel)
private theorem w215At136 : (wTest 2) 136 = true := by
  change [0].all (wChunk 2 136) = true
  simp only [List.all_cons,List.all_nil,w215At136Chunk00,Bool.and_self]
private theorem w215At137Chunk00 : wChunk 2 137 0 = true := (Fast.chunk_eq 2 137 0).symm.trans (by decide +kernel)
private theorem w215At137 : (wTest 2) 137 = true := by
  change [0].all (wChunk 2 137) = true
  simp only [List.all_cons,List.all_nil,w215At137Chunk00,Bool.and_self]
private theorem w215At138Chunk00 : wChunk 2 138 0 = true := (Fast.chunk_eq 2 138 0).symm.trans (by decide +kernel)
private theorem w215At138 : (wTest 2) 138 = true := by
  change [0].all (wChunk 2 138) = true
  simp only [List.all_cons,List.all_nil,w215At138Chunk00,Bool.and_self]
private theorem w215At139Chunk00 : wChunk 2 139 0 = true := (Fast.chunk_eq 2 139 0).symm.trans (by decide +kernel)
private theorem w215At139 : (wTest 2) 139 = true := by
  change [0].all (wChunk 2 139) = true
  simp only [List.all_cons,List.all_nil,w215At139Chunk00,Bool.and_self]
private theorem w215At140Chunk00 : wChunk 2 140 0 = true := (Fast.chunk_eq 2 140 0).symm.trans (by decide +kernel)
private theorem w215At140 : (wTest 2) 140 = true := by
  change [0].all (wChunk 2 140) = true
  simp only [List.all_cons,List.all_nil,w215At140Chunk00,Bool.and_self]
theorem w215Pass : w215Ids.all (wTest 2) = true := by
  simp only [w215Ids,List.all_cons,List.all_nil,w215At135,w215At136,w215At137,w215At138,w215At139,w215At140,Bool.and_self]

end Frankl.Certificate.Data
