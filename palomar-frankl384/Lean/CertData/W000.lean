module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w000Ids : List ℕ := [0,1,2,3,4,5,6,7,8]
private theorem w000At000Chunk00 : wChunk 0 0 0 = true := (Fast.chunk_eq 0 0 0).symm.trans (by decide +kernel)
private theorem w000At000Chunk01 : wChunk 0 0 1 = true := (Fast.chunk_eq 0 0 1).symm.trans (by decide +kernel)
private theorem w000At000Chunk02 : wChunk 0 0 2 = true := (Fast.chunk_eq 0 0 2).symm.trans (by decide +kernel)
private theorem w000At000Chunk03 : wChunk 0 0 3 = true := (Fast.chunk_eq 0 0 3).symm.trans (by decide +kernel)
private theorem w000At000Chunk04 : wChunk 0 0 4 = true := (Fast.chunk_eq 0 0 4).symm.trans (by decide +kernel)
private theorem w000At000Chunk05 : wChunk 0 0 5 = true := (Fast.chunk_eq 0 0 5).symm.trans (by decide +kernel)
private theorem w000At000Chunk06 : wChunk 0 0 6 = true := (Fast.chunk_eq 0 0 6).symm.trans (by decide +kernel)
private theorem w000At000Chunk07 : wChunk 0 0 7 = true := (Fast.chunk_eq 0 0 7).symm.trans (by decide +kernel)
private theorem w000At000Chunk08 : wChunk 0 0 8 = true := (Fast.chunk_eq 0 0 8).symm.trans (by decide +kernel)
private theorem w000At000Chunk09 : wChunk 0 0 9 = true := (Fast.chunk_eq 0 0 9).symm.trans (by decide +kernel)
private theorem w000At000Chunk10 : wChunk 0 0 10 = true := (Fast.chunk_eq 0 0 10).symm.trans (by decide +kernel)
private theorem w000At000Chunk11 : wChunk 0 0 11 = true := (Fast.chunk_eq 0 0 11).symm.trans (by decide +kernel)
private theorem w000At000Chunk12 : wChunk 0 0 12 = true := (Fast.chunk_eq 0 0 12).symm.trans (by decide +kernel)
private theorem w000At000Chunk13 : wChunk 0 0 13 = true := (Fast.chunk_eq 0 0 13).symm.trans (by decide +kernel)
private theorem w000At000Chunk14 : wChunk 0 0 14 = true := (Fast.chunk_eq 0 0 14).symm.trans (by decide +kernel)
private theorem w000At000Chunk15 : wChunk 0 0 15 = true := (Fast.chunk_eq 0 0 15).symm.trans (by decide +kernel)
private theorem w000At000Chunk16 : wChunk 0 0 16 = true := (Fast.chunk_eq 0 0 16).symm.trans (by decide +kernel)
private theorem w000At000Chunk17 : wChunk 0 0 17 = true := (Fast.chunk_eq 0 0 17).symm.trans (by decide +kernel)
private theorem w000At000 : (wTest 0) 0 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17].all (wChunk 0 0) = true
  simp only [List.all_cons,List.all_nil,w000At000Chunk00,w000At000Chunk01,w000At000Chunk02,w000At000Chunk03,w000At000Chunk04,w000At000Chunk05,w000At000Chunk06,w000At000Chunk07,w000At000Chunk08,w000At000Chunk09,w000At000Chunk10,w000At000Chunk11,w000At000Chunk12,w000At000Chunk13,w000At000Chunk14,w000At000Chunk15,w000At000Chunk16,w000At000Chunk17,Bool.and_self]
private theorem w000At001Chunk00 : wChunk 0 1 0 = true := (Fast.chunk_eq 0 1 0).symm.trans (by decide +kernel)
private theorem w000At001Chunk01 : wChunk 0 1 1 = true := (Fast.chunk_eq 0 1 1).symm.trans (by decide +kernel)
private theorem w000At001Chunk02 : wChunk 0 1 2 = true := (Fast.chunk_eq 0 1 2).symm.trans (by decide +kernel)
private theorem w000At001Chunk03 : wChunk 0 1 3 = true := (Fast.chunk_eq 0 1 3).symm.trans (by decide +kernel)
private theorem w000At001Chunk04 : wChunk 0 1 4 = true := (Fast.chunk_eq 0 1 4).symm.trans (by decide +kernel)
private theorem w000At001Chunk05 : wChunk 0 1 5 = true := (Fast.chunk_eq 0 1 5).symm.trans (by decide +kernel)
private theorem w000At001Chunk06 : wChunk 0 1 6 = true := (Fast.chunk_eq 0 1 6).symm.trans (by decide +kernel)
private theorem w000At001Chunk07 : wChunk 0 1 7 = true := (Fast.chunk_eq 0 1 7).symm.trans (by decide +kernel)
private theorem w000At001Chunk08 : wChunk 0 1 8 = true := (Fast.chunk_eq 0 1 8).symm.trans (by decide +kernel)
private theorem w000At001Chunk09 : wChunk 0 1 9 = true := (Fast.chunk_eq 0 1 9).symm.trans (by decide +kernel)
private theorem w000At001Chunk10 : wChunk 0 1 10 = true := (Fast.chunk_eq 0 1 10).symm.trans (by decide +kernel)
private theorem w000At001Chunk11 : wChunk 0 1 11 = true := (Fast.chunk_eq 0 1 11).symm.trans (by decide +kernel)
private theorem w000At001Chunk12 : wChunk 0 1 12 = true := (Fast.chunk_eq 0 1 12).symm.trans (by decide +kernel)
private theorem w000At001Chunk13 : wChunk 0 1 13 = true := (Fast.chunk_eq 0 1 13).symm.trans (by decide +kernel)
private theorem w000At001Chunk14 : wChunk 0 1 14 = true := (Fast.chunk_eq 0 1 14).symm.trans (by decide +kernel)
private theorem w000At001Chunk15 : wChunk 0 1 15 = true := (Fast.chunk_eq 0 1 15).symm.trans (by decide +kernel)
private theorem w000At001Chunk16 : wChunk 0 1 16 = true := (Fast.chunk_eq 0 1 16).symm.trans (by decide +kernel)
private theorem w000At001Chunk17 : wChunk 0 1 17 = true := (Fast.chunk_eq 0 1 17).symm.trans (by decide +kernel)
private theorem w000At001 : (wTest 0) 1 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17].all (wChunk 0 1) = true
  simp only [List.all_cons,List.all_nil,w000At001Chunk00,w000At001Chunk01,w000At001Chunk02,w000At001Chunk03,w000At001Chunk04,w000At001Chunk05,w000At001Chunk06,w000At001Chunk07,w000At001Chunk08,w000At001Chunk09,w000At001Chunk10,w000At001Chunk11,w000At001Chunk12,w000At001Chunk13,w000At001Chunk14,w000At001Chunk15,w000At001Chunk16,w000At001Chunk17,Bool.and_self]
private theorem w000At002Chunk00 : wChunk 0 2 0 = true := (Fast.chunk_eq 0 2 0).symm.trans (by decide +kernel)
private theorem w000At002Chunk01 : wChunk 0 2 1 = true := (Fast.chunk_eq 0 2 1).symm.trans (by decide +kernel)
private theorem w000At002Chunk02 : wChunk 0 2 2 = true := (Fast.chunk_eq 0 2 2).symm.trans (by decide +kernel)
private theorem w000At002Chunk03 : wChunk 0 2 3 = true := (Fast.chunk_eq 0 2 3).symm.trans (by decide +kernel)
private theorem w000At002Chunk04 : wChunk 0 2 4 = true := (Fast.chunk_eq 0 2 4).symm.trans (by decide +kernel)
private theorem w000At002Chunk05 : wChunk 0 2 5 = true := (Fast.chunk_eq 0 2 5).symm.trans (by decide +kernel)
private theorem w000At002Chunk06 : wChunk 0 2 6 = true := (Fast.chunk_eq 0 2 6).symm.trans (by decide +kernel)
private theorem w000At002Chunk07 : wChunk 0 2 7 = true := (Fast.chunk_eq 0 2 7).symm.trans (by decide +kernel)
private theorem w000At002Chunk08 : wChunk 0 2 8 = true := (Fast.chunk_eq 0 2 8).symm.trans (by decide +kernel)
private theorem w000At002Chunk09 : wChunk 0 2 9 = true := (Fast.chunk_eq 0 2 9).symm.trans (by decide +kernel)
private theorem w000At002Chunk10 : wChunk 0 2 10 = true := (Fast.chunk_eq 0 2 10).symm.trans (by decide +kernel)
private theorem w000At002Chunk11 : wChunk 0 2 11 = true := (Fast.chunk_eq 0 2 11).symm.trans (by decide +kernel)
private theorem w000At002Chunk12 : wChunk 0 2 12 = true := (Fast.chunk_eq 0 2 12).symm.trans (by decide +kernel)
private theorem w000At002Chunk13 : wChunk 0 2 13 = true := (Fast.chunk_eq 0 2 13).symm.trans (by decide +kernel)
private theorem w000At002Chunk14 : wChunk 0 2 14 = true := (Fast.chunk_eq 0 2 14).symm.trans (by decide +kernel)
private theorem w000At002Chunk15 : wChunk 0 2 15 = true := (Fast.chunk_eq 0 2 15).symm.trans (by decide +kernel)
private theorem w000At002Chunk16 : wChunk 0 2 16 = true := (Fast.chunk_eq 0 2 16).symm.trans (by decide +kernel)
private theorem w000At002Chunk17 : wChunk 0 2 17 = true := (Fast.chunk_eq 0 2 17).symm.trans (by decide +kernel)
private theorem w000At002 : (wTest 0) 2 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17].all (wChunk 0 2) = true
  simp only [List.all_cons,List.all_nil,w000At002Chunk00,w000At002Chunk01,w000At002Chunk02,w000At002Chunk03,w000At002Chunk04,w000At002Chunk05,w000At002Chunk06,w000At002Chunk07,w000At002Chunk08,w000At002Chunk09,w000At002Chunk10,w000At002Chunk11,w000At002Chunk12,w000At002Chunk13,w000At002Chunk14,w000At002Chunk15,w000At002Chunk16,w000At002Chunk17,Bool.and_self]
private theorem w000At003Chunk00 : wChunk 0 3 0 = true := (Fast.chunk_eq 0 3 0).symm.trans (by decide +kernel)
private theorem w000At003Chunk01 : wChunk 0 3 1 = true := (Fast.chunk_eq 0 3 1).symm.trans (by decide +kernel)
private theorem w000At003Chunk02 : wChunk 0 3 2 = true := (Fast.chunk_eq 0 3 2).symm.trans (by decide +kernel)
private theorem w000At003Chunk03 : wChunk 0 3 3 = true := (Fast.chunk_eq 0 3 3).symm.trans (by decide +kernel)
private theorem w000At003Chunk04 : wChunk 0 3 4 = true := (Fast.chunk_eq 0 3 4).symm.trans (by decide +kernel)
private theorem w000At003Chunk05 : wChunk 0 3 5 = true := (Fast.chunk_eq 0 3 5).symm.trans (by decide +kernel)
private theorem w000At003Chunk06 : wChunk 0 3 6 = true := (Fast.chunk_eq 0 3 6).symm.trans (by decide +kernel)
private theorem w000At003Chunk07 : wChunk 0 3 7 = true := (Fast.chunk_eq 0 3 7).symm.trans (by decide +kernel)
private theorem w000At003Chunk08 : wChunk 0 3 8 = true := (Fast.chunk_eq 0 3 8).symm.trans (by decide +kernel)
private theorem w000At003Chunk09 : wChunk 0 3 9 = true := (Fast.chunk_eq 0 3 9).symm.trans (by decide +kernel)
private theorem w000At003Chunk10 : wChunk 0 3 10 = true := (Fast.chunk_eq 0 3 10).symm.trans (by decide +kernel)
private theorem w000At003Chunk11 : wChunk 0 3 11 = true := (Fast.chunk_eq 0 3 11).symm.trans (by decide +kernel)
private theorem w000At003Chunk12 : wChunk 0 3 12 = true := (Fast.chunk_eq 0 3 12).symm.trans (by decide +kernel)
private theorem w000At003Chunk13 : wChunk 0 3 13 = true := (Fast.chunk_eq 0 3 13).symm.trans (by decide +kernel)
private theorem w000At003Chunk14 : wChunk 0 3 14 = true := (Fast.chunk_eq 0 3 14).symm.trans (by decide +kernel)
private theorem w000At003Chunk15 : wChunk 0 3 15 = true := (Fast.chunk_eq 0 3 15).symm.trans (by decide +kernel)
private theorem w000At003Chunk16 : wChunk 0 3 16 = true := (Fast.chunk_eq 0 3 16).symm.trans (by decide +kernel)
private theorem w000At003Chunk17 : wChunk 0 3 17 = true := (Fast.chunk_eq 0 3 17).symm.trans (by decide +kernel)
private theorem w000At003 : (wTest 0) 3 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17].all (wChunk 0 3) = true
  simp only [List.all_cons,List.all_nil,w000At003Chunk00,w000At003Chunk01,w000At003Chunk02,w000At003Chunk03,w000At003Chunk04,w000At003Chunk05,w000At003Chunk06,w000At003Chunk07,w000At003Chunk08,w000At003Chunk09,w000At003Chunk10,w000At003Chunk11,w000At003Chunk12,w000At003Chunk13,w000At003Chunk14,w000At003Chunk15,w000At003Chunk16,w000At003Chunk17,Bool.and_self]
private theorem w000At004Chunk00 : wChunk 0 4 0 = true := (Fast.chunk_eq 0 4 0).symm.trans (by decide +kernel)
private theorem w000At004Chunk01 : wChunk 0 4 1 = true := (Fast.chunk_eq 0 4 1).symm.trans (by decide +kernel)
private theorem w000At004Chunk02 : wChunk 0 4 2 = true := (Fast.chunk_eq 0 4 2).symm.trans (by decide +kernel)
private theorem w000At004Chunk03 : wChunk 0 4 3 = true := (Fast.chunk_eq 0 4 3).symm.trans (by decide +kernel)
private theorem w000At004Chunk04 : wChunk 0 4 4 = true := (Fast.chunk_eq 0 4 4).symm.trans (by decide +kernel)
private theorem w000At004Chunk05 : wChunk 0 4 5 = true := (Fast.chunk_eq 0 4 5).symm.trans (by decide +kernel)
private theorem w000At004Chunk06 : wChunk 0 4 6 = true := (Fast.chunk_eq 0 4 6).symm.trans (by decide +kernel)
private theorem w000At004Chunk07 : wChunk 0 4 7 = true := (Fast.chunk_eq 0 4 7).symm.trans (by decide +kernel)
private theorem w000At004Chunk08 : wChunk 0 4 8 = true := (Fast.chunk_eq 0 4 8).symm.trans (by decide +kernel)
private theorem w000At004Chunk09 : wChunk 0 4 9 = true := (Fast.chunk_eq 0 4 9).symm.trans (by decide +kernel)
private theorem w000At004Chunk10 : wChunk 0 4 10 = true := (Fast.chunk_eq 0 4 10).symm.trans (by decide +kernel)
private theorem w000At004Chunk11 : wChunk 0 4 11 = true := (Fast.chunk_eq 0 4 11).symm.trans (by decide +kernel)
private theorem w000At004Chunk12 : wChunk 0 4 12 = true := (Fast.chunk_eq 0 4 12).symm.trans (by decide +kernel)
private theorem w000At004Chunk13 : wChunk 0 4 13 = true := (Fast.chunk_eq 0 4 13).symm.trans (by decide +kernel)
private theorem w000At004Chunk14 : wChunk 0 4 14 = true := (Fast.chunk_eq 0 4 14).symm.trans (by decide +kernel)
private theorem w000At004Chunk15 : wChunk 0 4 15 = true := (Fast.chunk_eq 0 4 15).symm.trans (by decide +kernel)
private theorem w000At004Chunk16 : wChunk 0 4 16 = true := (Fast.chunk_eq 0 4 16).symm.trans (by decide +kernel)
private theorem w000At004Chunk17 : wChunk 0 4 17 = true := (Fast.chunk_eq 0 4 17).symm.trans (by decide +kernel)
private theorem w000At004 : (wTest 0) 4 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17].all (wChunk 0 4) = true
  simp only [List.all_cons,List.all_nil,w000At004Chunk00,w000At004Chunk01,w000At004Chunk02,w000At004Chunk03,w000At004Chunk04,w000At004Chunk05,w000At004Chunk06,w000At004Chunk07,w000At004Chunk08,w000At004Chunk09,w000At004Chunk10,w000At004Chunk11,w000At004Chunk12,w000At004Chunk13,w000At004Chunk14,w000At004Chunk15,w000At004Chunk16,w000At004Chunk17,Bool.and_self]
private theorem w000At005Chunk00 : wChunk 0 5 0 = true := (Fast.chunk_eq 0 5 0).symm.trans (by decide +kernel)
private theorem w000At005Chunk01 : wChunk 0 5 1 = true := (Fast.chunk_eq 0 5 1).symm.trans (by decide +kernel)
private theorem w000At005Chunk02 : wChunk 0 5 2 = true := (Fast.chunk_eq 0 5 2).symm.trans (by decide +kernel)
private theorem w000At005Chunk03 : wChunk 0 5 3 = true := (Fast.chunk_eq 0 5 3).symm.trans (by decide +kernel)
private theorem w000At005Chunk04 : wChunk 0 5 4 = true := (Fast.chunk_eq 0 5 4).symm.trans (by decide +kernel)
private theorem w000At005Chunk05 : wChunk 0 5 5 = true := (Fast.chunk_eq 0 5 5).symm.trans (by decide +kernel)
private theorem w000At005Chunk06 : wChunk 0 5 6 = true := (Fast.chunk_eq 0 5 6).symm.trans (by decide +kernel)
private theorem w000At005Chunk07 : wChunk 0 5 7 = true := (Fast.chunk_eq 0 5 7).symm.trans (by decide +kernel)
private theorem w000At005Chunk08 : wChunk 0 5 8 = true := (Fast.chunk_eq 0 5 8).symm.trans (by decide +kernel)
private theorem w000At005Chunk09 : wChunk 0 5 9 = true := (Fast.chunk_eq 0 5 9).symm.trans (by decide +kernel)
private theorem w000At005Chunk10 : wChunk 0 5 10 = true := (Fast.chunk_eq 0 5 10).symm.trans (by decide +kernel)
private theorem w000At005Chunk11 : wChunk 0 5 11 = true := (Fast.chunk_eq 0 5 11).symm.trans (by decide +kernel)
private theorem w000At005Chunk12 : wChunk 0 5 12 = true := (Fast.chunk_eq 0 5 12).symm.trans (by decide +kernel)
private theorem w000At005Chunk13 : wChunk 0 5 13 = true := (Fast.chunk_eq 0 5 13).symm.trans (by decide +kernel)
private theorem w000At005Chunk14 : wChunk 0 5 14 = true := (Fast.chunk_eq 0 5 14).symm.trans (by decide +kernel)
private theorem w000At005Chunk15 : wChunk 0 5 15 = true := (Fast.chunk_eq 0 5 15).symm.trans (by decide +kernel)
private theorem w000At005Chunk16 : wChunk 0 5 16 = true := (Fast.chunk_eq 0 5 16).symm.trans (by decide +kernel)
private theorem w000At005 : (wTest 0) 5 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 0 5) = true
  simp only [List.all_cons,List.all_nil,w000At005Chunk00,w000At005Chunk01,w000At005Chunk02,w000At005Chunk03,w000At005Chunk04,w000At005Chunk05,w000At005Chunk06,w000At005Chunk07,w000At005Chunk08,w000At005Chunk09,w000At005Chunk10,w000At005Chunk11,w000At005Chunk12,w000At005Chunk13,w000At005Chunk14,w000At005Chunk15,w000At005Chunk16,Bool.and_self]
private theorem w000At006Chunk00 : wChunk 0 6 0 = true := (Fast.chunk_eq 0 6 0).symm.trans (by decide +kernel)
private theorem w000At006Chunk01 : wChunk 0 6 1 = true := (Fast.chunk_eq 0 6 1).symm.trans (by decide +kernel)
private theorem w000At006Chunk02 : wChunk 0 6 2 = true := (Fast.chunk_eq 0 6 2).symm.trans (by decide +kernel)
private theorem w000At006Chunk03 : wChunk 0 6 3 = true := (Fast.chunk_eq 0 6 3).symm.trans (by decide +kernel)
private theorem w000At006Chunk04 : wChunk 0 6 4 = true := (Fast.chunk_eq 0 6 4).symm.trans (by decide +kernel)
private theorem w000At006Chunk05 : wChunk 0 6 5 = true := (Fast.chunk_eq 0 6 5).symm.trans (by decide +kernel)
private theorem w000At006Chunk06 : wChunk 0 6 6 = true := (Fast.chunk_eq 0 6 6).symm.trans (by decide +kernel)
private theorem w000At006Chunk07 : wChunk 0 6 7 = true := (Fast.chunk_eq 0 6 7).symm.trans (by decide +kernel)
private theorem w000At006Chunk08 : wChunk 0 6 8 = true := (Fast.chunk_eq 0 6 8).symm.trans (by decide +kernel)
private theorem w000At006Chunk09 : wChunk 0 6 9 = true := (Fast.chunk_eq 0 6 9).symm.trans (by decide +kernel)
private theorem w000At006Chunk10 : wChunk 0 6 10 = true := (Fast.chunk_eq 0 6 10).symm.trans (by decide +kernel)
private theorem w000At006Chunk11 : wChunk 0 6 11 = true := (Fast.chunk_eq 0 6 11).symm.trans (by decide +kernel)
private theorem w000At006Chunk12 : wChunk 0 6 12 = true := (Fast.chunk_eq 0 6 12).symm.trans (by decide +kernel)
private theorem w000At006Chunk13 : wChunk 0 6 13 = true := (Fast.chunk_eq 0 6 13).symm.trans (by decide +kernel)
private theorem w000At006Chunk14 : wChunk 0 6 14 = true := (Fast.chunk_eq 0 6 14).symm.trans (by decide +kernel)
private theorem w000At006Chunk15 : wChunk 0 6 15 = true := (Fast.chunk_eq 0 6 15).symm.trans (by decide +kernel)
private theorem w000At006Chunk16 : wChunk 0 6 16 = true := (Fast.chunk_eq 0 6 16).symm.trans (by decide +kernel)
private theorem w000At006 : (wTest 0) 6 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 0 6) = true
  simp only [List.all_cons,List.all_nil,w000At006Chunk00,w000At006Chunk01,w000At006Chunk02,w000At006Chunk03,w000At006Chunk04,w000At006Chunk05,w000At006Chunk06,w000At006Chunk07,w000At006Chunk08,w000At006Chunk09,w000At006Chunk10,w000At006Chunk11,w000At006Chunk12,w000At006Chunk13,w000At006Chunk14,w000At006Chunk15,w000At006Chunk16,Bool.and_self]
private theorem w000At007Chunk00 : wChunk 0 7 0 = true := (Fast.chunk_eq 0 7 0).symm.trans (by decide +kernel)
private theorem w000At007Chunk01 : wChunk 0 7 1 = true := (Fast.chunk_eq 0 7 1).symm.trans (by decide +kernel)
private theorem w000At007Chunk02 : wChunk 0 7 2 = true := (Fast.chunk_eq 0 7 2).symm.trans (by decide +kernel)
private theorem w000At007Chunk03 : wChunk 0 7 3 = true := (Fast.chunk_eq 0 7 3).symm.trans (by decide +kernel)
private theorem w000At007Chunk04 : wChunk 0 7 4 = true := (Fast.chunk_eq 0 7 4).symm.trans (by decide +kernel)
private theorem w000At007Chunk05 : wChunk 0 7 5 = true := (Fast.chunk_eq 0 7 5).symm.trans (by decide +kernel)
private theorem w000At007Chunk06 : wChunk 0 7 6 = true := (Fast.chunk_eq 0 7 6).symm.trans (by decide +kernel)
private theorem w000At007Chunk07 : wChunk 0 7 7 = true := (Fast.chunk_eq 0 7 7).symm.trans (by decide +kernel)
private theorem w000At007Chunk08 : wChunk 0 7 8 = true := (Fast.chunk_eq 0 7 8).symm.trans (by decide +kernel)
private theorem w000At007Chunk09 : wChunk 0 7 9 = true := (Fast.chunk_eq 0 7 9).symm.trans (by decide +kernel)
private theorem w000At007Chunk10 : wChunk 0 7 10 = true := (Fast.chunk_eq 0 7 10).symm.trans (by decide +kernel)
private theorem w000At007Chunk11 : wChunk 0 7 11 = true := (Fast.chunk_eq 0 7 11).symm.trans (by decide +kernel)
private theorem w000At007Chunk12 : wChunk 0 7 12 = true := (Fast.chunk_eq 0 7 12).symm.trans (by decide +kernel)
private theorem w000At007Chunk13 : wChunk 0 7 13 = true := (Fast.chunk_eq 0 7 13).symm.trans (by decide +kernel)
private theorem w000At007Chunk14 : wChunk 0 7 14 = true := (Fast.chunk_eq 0 7 14).symm.trans (by decide +kernel)
private theorem w000At007Chunk15 : wChunk 0 7 15 = true := (Fast.chunk_eq 0 7 15).symm.trans (by decide +kernel)
private theorem w000At007Chunk16 : wChunk 0 7 16 = true := (Fast.chunk_eq 0 7 16).symm.trans (by decide +kernel)
private theorem w000At007 : (wTest 0) 7 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 0 7) = true
  simp only [List.all_cons,List.all_nil,w000At007Chunk00,w000At007Chunk01,w000At007Chunk02,w000At007Chunk03,w000At007Chunk04,w000At007Chunk05,w000At007Chunk06,w000At007Chunk07,w000At007Chunk08,w000At007Chunk09,w000At007Chunk10,w000At007Chunk11,w000At007Chunk12,w000At007Chunk13,w000At007Chunk14,w000At007Chunk15,w000At007Chunk16,Bool.and_self]
private theorem w000At008Chunk00 : wChunk 0 8 0 = true := (Fast.chunk_eq 0 8 0).symm.trans (by decide +kernel)
private theorem w000At008Chunk01 : wChunk 0 8 1 = true := (Fast.chunk_eq 0 8 1).symm.trans (by decide +kernel)
private theorem w000At008Chunk02 : wChunk 0 8 2 = true := (Fast.chunk_eq 0 8 2).symm.trans (by decide +kernel)
private theorem w000At008Chunk03 : wChunk 0 8 3 = true := (Fast.chunk_eq 0 8 3).symm.trans (by decide +kernel)
private theorem w000At008Chunk04 : wChunk 0 8 4 = true := (Fast.chunk_eq 0 8 4).symm.trans (by decide +kernel)
private theorem w000At008Chunk05 : wChunk 0 8 5 = true := (Fast.chunk_eq 0 8 5).symm.trans (by decide +kernel)
private theorem w000At008Chunk06 : wChunk 0 8 6 = true := (Fast.chunk_eq 0 8 6).symm.trans (by decide +kernel)
private theorem w000At008Chunk07 : wChunk 0 8 7 = true := (Fast.chunk_eq 0 8 7).symm.trans (by decide +kernel)
private theorem w000At008Chunk08 : wChunk 0 8 8 = true := (Fast.chunk_eq 0 8 8).symm.trans (by decide +kernel)
private theorem w000At008Chunk09 : wChunk 0 8 9 = true := (Fast.chunk_eq 0 8 9).symm.trans (by decide +kernel)
private theorem w000At008Chunk10 : wChunk 0 8 10 = true := (Fast.chunk_eq 0 8 10).symm.trans (by decide +kernel)
private theorem w000At008Chunk11 : wChunk 0 8 11 = true := (Fast.chunk_eq 0 8 11).symm.trans (by decide +kernel)
private theorem w000At008Chunk12 : wChunk 0 8 12 = true := (Fast.chunk_eq 0 8 12).symm.trans (by decide +kernel)
private theorem w000At008Chunk13 : wChunk 0 8 13 = true := (Fast.chunk_eq 0 8 13).symm.trans (by decide +kernel)
private theorem w000At008Chunk14 : wChunk 0 8 14 = true := (Fast.chunk_eq 0 8 14).symm.trans (by decide +kernel)
private theorem w000At008Chunk15 : wChunk 0 8 15 = true := (Fast.chunk_eq 0 8 15).symm.trans (by decide +kernel)
private theorem w000At008Chunk16 : wChunk 0 8 16 = true := (Fast.chunk_eq 0 8 16).symm.trans (by decide +kernel)
private theorem w000At008 : (wTest 0) 8 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 0 8) = true
  simp only [List.all_cons,List.all_nil,w000At008Chunk00,w000At008Chunk01,w000At008Chunk02,w000At008Chunk03,w000At008Chunk04,w000At008Chunk05,w000At008Chunk06,w000At008Chunk07,w000At008Chunk08,w000At008Chunk09,w000At008Chunk10,w000At008Chunk11,w000At008Chunk12,w000At008Chunk13,w000At008Chunk14,w000At008Chunk15,w000At008Chunk16,Bool.and_self]
theorem w000Pass : w000Ids.all (wTest 0) = true := by
  simp only [w000Ids,List.all_cons,List.all_nil,w000At000,w000At001,w000At002,w000At003,w000At004,w000At005,w000At006,w000At007,w000At008,Bool.and_self]

end Frankl.Certificate.Data
