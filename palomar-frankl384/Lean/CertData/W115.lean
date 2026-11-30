module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w115Ids : List ℕ := [135,136,137,138,139,140]
private theorem w115At135Chunk00 : wChunk 1 135 0 = true := (Fast.chunk_eq 1 135 0).symm.trans (by decide +kernel)
private theorem w115At135 : (wTest 1) 135 = true := by
  change [0].all (wChunk 1 135) = true
  simp only [List.all_cons,List.all_nil,w115At135Chunk00,Bool.and_self]
private theorem w115At136Chunk00 : wChunk 1 136 0 = true := (Fast.chunk_eq 1 136 0).symm.trans (by decide +kernel)
private theorem w115At136 : (wTest 1) 136 = true := by
  change [0].all (wChunk 1 136) = true
  simp only [List.all_cons,List.all_nil,w115At136Chunk00,Bool.and_self]
private theorem w115At137Chunk00 : wChunk 1 137 0 = true := (Fast.chunk_eq 1 137 0).symm.trans (by decide +kernel)
private theorem w115At137 : (wTest 1) 137 = true := by
  change [0].all (wChunk 1 137) = true
  simp only [List.all_cons,List.all_nil,w115At137Chunk00,Bool.and_self]
private theorem w115At138Chunk00 : wChunk 1 138 0 = true := (Fast.chunk_eq 1 138 0).symm.trans (by decide +kernel)
private theorem w115At138 : (wTest 1) 138 = true := by
  change [0].all (wChunk 1 138) = true
  simp only [List.all_cons,List.all_nil,w115At138Chunk00,Bool.and_self]
private theorem w115At139Chunk00 : wChunk 1 139 0 = true := (Fast.chunk_eq 1 139 0).symm.trans (by decide +kernel)
private theorem w115At139 : (wTest 1) 139 = true := by
  change [0].all (wChunk 1 139) = true
  simp only [List.all_cons,List.all_nil,w115At139Chunk00,Bool.and_self]
private theorem w115At140Chunk00 : wChunk 1 140 0 = true := (Fast.chunk_eq 1 140 0).symm.trans (by decide +kernel)
private theorem w115At140 : (wTest 1) 140 = true := by
  change [0].all (wChunk 1 140) = true
  simp only [List.all_cons,List.all_nil,w115At140Chunk00,Bool.and_self]
theorem w115Pass : w115Ids.all (wTest 1) = true := by
  simp only [w115Ids,List.all_cons,List.all_nil,w115At135,w115At136,w115At137,w115At138,w115At139,w115At140,Bool.and_self]

end Frankl.Certificate.Data
