module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w015Ids : List ℕ := [135,136,137,138,139,140]
private theorem w015At135Chunk00 : wChunk 0 135 0 = true := (Fast.chunk_eq 0 135 0).symm.trans (by decide +kernel)
private theorem w015At135 : (wTest 0) 135 = true := by
  change [0].all (wChunk 0 135) = true
  simp only [List.all_cons,List.all_nil,w015At135Chunk00,Bool.and_self]
private theorem w015At136Chunk00 : wChunk 0 136 0 = true := (Fast.chunk_eq 0 136 0).symm.trans (by decide +kernel)
private theorem w015At136 : (wTest 0) 136 = true := by
  change [0].all (wChunk 0 136) = true
  simp only [List.all_cons,List.all_nil,w015At136Chunk00,Bool.and_self]
private theorem w015At137Chunk00 : wChunk 0 137 0 = true := (Fast.chunk_eq 0 137 0).symm.trans (by decide +kernel)
private theorem w015At137 : (wTest 0) 137 = true := by
  change [0].all (wChunk 0 137) = true
  simp only [List.all_cons,List.all_nil,w015At137Chunk00,Bool.and_self]
private theorem w015At138Chunk00 : wChunk 0 138 0 = true := (Fast.chunk_eq 0 138 0).symm.trans (by decide +kernel)
private theorem w015At138 : (wTest 0) 138 = true := by
  change [0].all (wChunk 0 138) = true
  simp only [List.all_cons,List.all_nil,w015At138Chunk00,Bool.and_self]
private theorem w015At139Chunk00 : wChunk 0 139 0 = true := (Fast.chunk_eq 0 139 0).symm.trans (by decide +kernel)
private theorem w015At139 : (wTest 0) 139 = true := by
  change [0].all (wChunk 0 139) = true
  simp only [List.all_cons,List.all_nil,w015At139Chunk00,Bool.and_self]
private theorem w015At140Chunk00 : wChunk 0 140 0 = true := (Fast.chunk_eq 0 140 0).symm.trans (by decide +kernel)
private theorem w015At140 : (wTest 0) 140 = true := by
  change [0].all (wChunk 0 140) = true
  simp only [List.all_cons,List.all_nil,w015At140Chunk00,Bool.and_self]
theorem w015Pass : w015Ids.all (wTest 0) = true := by
  simp only [w015Ids,List.all_cons,List.all_nil,w015At135,w015At136,w015At137,w015At138,w015At139,w015At140,Bool.and_self]

end Frankl.Certificate.Data
