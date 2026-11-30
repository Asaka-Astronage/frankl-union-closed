module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w100Ids : List ℕ := [0,1,2,3,4,5,6,7,8]
private theorem w100At000Chunk00 : wChunk 1 0 0 = true := (Fast.chunk_eq 1 0 0).symm.trans (by decide +kernel)
private theorem w100At000Chunk01 : wChunk 1 0 1 = true := (Fast.chunk_eq 1 0 1).symm.trans (by decide +kernel)
private theorem w100At000Chunk02 : wChunk 1 0 2 = true := (Fast.chunk_eq 1 0 2).symm.trans (by decide +kernel)
private theorem w100At000Chunk03 : wChunk 1 0 3 = true := (Fast.chunk_eq 1 0 3).symm.trans (by decide +kernel)
private theorem w100At000Chunk04 : wChunk 1 0 4 = true := (Fast.chunk_eq 1 0 4).symm.trans (by decide +kernel)
private theorem w100At000Chunk05 : wChunk 1 0 5 = true := (Fast.chunk_eq 1 0 5).symm.trans (by decide +kernel)
private theorem w100At000Chunk06 : wChunk 1 0 6 = true := (Fast.chunk_eq 1 0 6).symm.trans (by decide +kernel)
private theorem w100At000Chunk07 : wChunk 1 0 7 = true := (Fast.chunk_eq 1 0 7).symm.trans (by decide +kernel)
private theorem w100At000Chunk08 : wChunk 1 0 8 = true := (Fast.chunk_eq 1 0 8).symm.trans (by decide +kernel)
private theorem w100At000Chunk09 : wChunk 1 0 9 = true := (Fast.chunk_eq 1 0 9).symm.trans (by decide +kernel)
private theorem w100At000Chunk10 : wChunk 1 0 10 = true := (Fast.chunk_eq 1 0 10).symm.trans (by decide +kernel)
private theorem w100At000Chunk11 : wChunk 1 0 11 = true := (Fast.chunk_eq 1 0 11).symm.trans (by decide +kernel)
private theorem w100At000Chunk12 : wChunk 1 0 12 = true := (Fast.chunk_eq 1 0 12).symm.trans (by decide +kernel)
private theorem w100At000Chunk13 : wChunk 1 0 13 = true := (Fast.chunk_eq 1 0 13).symm.trans (by decide +kernel)
private theorem w100At000Chunk14 : wChunk 1 0 14 = true := (Fast.chunk_eq 1 0 14).symm.trans (by decide +kernel)
private theorem w100At000Chunk15 : wChunk 1 0 15 = true := (Fast.chunk_eq 1 0 15).symm.trans (by decide +kernel)
private theorem w100At000Chunk16 : wChunk 1 0 16 = true := (Fast.chunk_eq 1 0 16).symm.trans (by decide +kernel)
private theorem w100At000Chunk17 : wChunk 1 0 17 = true := (Fast.chunk_eq 1 0 17).symm.trans (by decide +kernel)
private theorem w100At000 : (wTest 1) 0 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17].all (wChunk 1 0) = true
  simp only [List.all_cons,List.all_nil,w100At000Chunk00,w100At000Chunk01,w100At000Chunk02,w100At000Chunk03,w100At000Chunk04,w100At000Chunk05,w100At000Chunk06,w100At000Chunk07,w100At000Chunk08,w100At000Chunk09,w100At000Chunk10,w100At000Chunk11,w100At000Chunk12,w100At000Chunk13,w100At000Chunk14,w100At000Chunk15,w100At000Chunk16,w100At000Chunk17,Bool.and_self]
private theorem w100At001Chunk00 : wChunk 1 1 0 = true := (Fast.chunk_eq 1 1 0).symm.trans (by decide +kernel)
private theorem w100At001Chunk01 : wChunk 1 1 1 = true := (Fast.chunk_eq 1 1 1).symm.trans (by decide +kernel)
private theorem w100At001Chunk02 : wChunk 1 1 2 = true := (Fast.chunk_eq 1 1 2).symm.trans (by decide +kernel)
private theorem w100At001Chunk03 : wChunk 1 1 3 = true := (Fast.chunk_eq 1 1 3).symm.trans (by decide +kernel)
private theorem w100At001Chunk04 : wChunk 1 1 4 = true := (Fast.chunk_eq 1 1 4).symm.trans (by decide +kernel)
private theorem w100At001Chunk05 : wChunk 1 1 5 = true := (Fast.chunk_eq 1 1 5).symm.trans (by decide +kernel)
private theorem w100At001Chunk06 : wChunk 1 1 6 = true := (Fast.chunk_eq 1 1 6).symm.trans (by decide +kernel)
private theorem w100At001Chunk07 : wChunk 1 1 7 = true := (Fast.chunk_eq 1 1 7).symm.trans (by decide +kernel)
private theorem w100At001Chunk08 : wChunk 1 1 8 = true := (Fast.chunk_eq 1 1 8).symm.trans (by decide +kernel)
private theorem w100At001Chunk09 : wChunk 1 1 9 = true := (Fast.chunk_eq 1 1 9).symm.trans (by decide +kernel)
private theorem w100At001Chunk10 : wChunk 1 1 10 = true := (Fast.chunk_eq 1 1 10).symm.trans (by decide +kernel)
private theorem w100At001Chunk11 : wChunk 1 1 11 = true := (Fast.chunk_eq 1 1 11).symm.trans (by decide +kernel)
private theorem w100At001Chunk12 : wChunk 1 1 12 = true := (Fast.chunk_eq 1 1 12).symm.trans (by decide +kernel)
private theorem w100At001Chunk13 : wChunk 1 1 13 = true := (Fast.chunk_eq 1 1 13).symm.trans (by decide +kernel)
private theorem w100At001Chunk14 : wChunk 1 1 14 = true := (Fast.chunk_eq 1 1 14).symm.trans (by decide +kernel)
private theorem w100At001Chunk15 : wChunk 1 1 15 = true := (Fast.chunk_eq 1 1 15).symm.trans (by decide +kernel)
private theorem w100At001Chunk16 : wChunk 1 1 16 = true := (Fast.chunk_eq 1 1 16).symm.trans (by decide +kernel)
private theorem w100At001Chunk17 : wChunk 1 1 17 = true := (Fast.chunk_eq 1 1 17).symm.trans (by decide +kernel)
private theorem w100At001 : (wTest 1) 1 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17].all (wChunk 1 1) = true
  simp only [List.all_cons,List.all_nil,w100At001Chunk00,w100At001Chunk01,w100At001Chunk02,w100At001Chunk03,w100At001Chunk04,w100At001Chunk05,w100At001Chunk06,w100At001Chunk07,w100At001Chunk08,w100At001Chunk09,w100At001Chunk10,w100At001Chunk11,w100At001Chunk12,w100At001Chunk13,w100At001Chunk14,w100At001Chunk15,w100At001Chunk16,w100At001Chunk17,Bool.and_self]
private theorem w100At002Chunk00 : wChunk 1 2 0 = true := (Fast.chunk_eq 1 2 0).symm.trans (by decide +kernel)
private theorem w100At002Chunk01 : wChunk 1 2 1 = true := (Fast.chunk_eq 1 2 1).symm.trans (by decide +kernel)
private theorem w100At002Chunk02 : wChunk 1 2 2 = true := (Fast.chunk_eq 1 2 2).symm.trans (by decide +kernel)
private theorem w100At002Chunk03 : wChunk 1 2 3 = true := (Fast.chunk_eq 1 2 3).symm.trans (by decide +kernel)
private theorem w100At002Chunk04 : wChunk 1 2 4 = true := (Fast.chunk_eq 1 2 4).symm.trans (by decide +kernel)
private theorem w100At002Chunk05 : wChunk 1 2 5 = true := (Fast.chunk_eq 1 2 5).symm.trans (by decide +kernel)
private theorem w100At002Chunk06 : wChunk 1 2 6 = true := (Fast.chunk_eq 1 2 6).symm.trans (by decide +kernel)
private theorem w100At002Chunk07 : wChunk 1 2 7 = true := (Fast.chunk_eq 1 2 7).symm.trans (by decide +kernel)
private theorem w100At002Chunk08 : wChunk 1 2 8 = true := (Fast.chunk_eq 1 2 8).symm.trans (by decide +kernel)
private theorem w100At002Chunk09 : wChunk 1 2 9 = true := (Fast.chunk_eq 1 2 9).symm.trans (by decide +kernel)
private theorem w100At002Chunk10 : wChunk 1 2 10 = true := (Fast.chunk_eq 1 2 10).symm.trans (by decide +kernel)
private theorem w100At002Chunk11 : wChunk 1 2 11 = true := (Fast.chunk_eq 1 2 11).symm.trans (by decide +kernel)
private theorem w100At002Chunk12 : wChunk 1 2 12 = true := (Fast.chunk_eq 1 2 12).symm.trans (by decide +kernel)
private theorem w100At002Chunk13 : wChunk 1 2 13 = true := (Fast.chunk_eq 1 2 13).symm.trans (by decide +kernel)
private theorem w100At002Chunk14 : wChunk 1 2 14 = true := (Fast.chunk_eq 1 2 14).symm.trans (by decide +kernel)
private theorem w100At002Chunk15 : wChunk 1 2 15 = true := (Fast.chunk_eq 1 2 15).symm.trans (by decide +kernel)
private theorem w100At002Chunk16 : wChunk 1 2 16 = true := (Fast.chunk_eq 1 2 16).symm.trans (by decide +kernel)
private theorem w100At002Chunk17 : wChunk 1 2 17 = true := (Fast.chunk_eq 1 2 17).symm.trans (by decide +kernel)
private theorem w100At002 : (wTest 1) 2 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17].all (wChunk 1 2) = true
  simp only [List.all_cons,List.all_nil,w100At002Chunk00,w100At002Chunk01,w100At002Chunk02,w100At002Chunk03,w100At002Chunk04,w100At002Chunk05,w100At002Chunk06,w100At002Chunk07,w100At002Chunk08,w100At002Chunk09,w100At002Chunk10,w100At002Chunk11,w100At002Chunk12,w100At002Chunk13,w100At002Chunk14,w100At002Chunk15,w100At002Chunk16,w100At002Chunk17,Bool.and_self]
private theorem w100At003Chunk00 : wChunk 1 3 0 = true := (Fast.chunk_eq 1 3 0).symm.trans (by decide +kernel)
private theorem w100At003Chunk01 : wChunk 1 3 1 = true := (Fast.chunk_eq 1 3 1).symm.trans (by decide +kernel)
private theorem w100At003Chunk02 : wChunk 1 3 2 = true := (Fast.chunk_eq 1 3 2).symm.trans (by decide +kernel)
private theorem w100At003Chunk03 : wChunk 1 3 3 = true := (Fast.chunk_eq 1 3 3).symm.trans (by decide +kernel)
private theorem w100At003Chunk04 : wChunk 1 3 4 = true := (Fast.chunk_eq 1 3 4).symm.trans (by decide +kernel)
private theorem w100At003Chunk05 : wChunk 1 3 5 = true := (Fast.chunk_eq 1 3 5).symm.trans (by decide +kernel)
private theorem w100At003Chunk06 : wChunk 1 3 6 = true := (Fast.chunk_eq 1 3 6).symm.trans (by decide +kernel)
private theorem w100At003Chunk07 : wChunk 1 3 7 = true := (Fast.chunk_eq 1 3 7).symm.trans (by decide +kernel)
private theorem w100At003Chunk08 : wChunk 1 3 8 = true := (Fast.chunk_eq 1 3 8).symm.trans (by decide +kernel)
private theorem w100At003Chunk09 : wChunk 1 3 9 = true := (Fast.chunk_eq 1 3 9).symm.trans (by decide +kernel)
private theorem w100At003Chunk10 : wChunk 1 3 10 = true := (Fast.chunk_eq 1 3 10).symm.trans (by decide +kernel)
private theorem w100At003Chunk11 : wChunk 1 3 11 = true := (Fast.chunk_eq 1 3 11).symm.trans (by decide +kernel)
private theorem w100At003Chunk12 : wChunk 1 3 12 = true := (Fast.chunk_eq 1 3 12).symm.trans (by decide +kernel)
private theorem w100At003Chunk13 : wChunk 1 3 13 = true := (Fast.chunk_eq 1 3 13).symm.trans (by decide +kernel)
private theorem w100At003Chunk14 : wChunk 1 3 14 = true := (Fast.chunk_eq 1 3 14).symm.trans (by decide +kernel)
private theorem w100At003Chunk15 : wChunk 1 3 15 = true := (Fast.chunk_eq 1 3 15).symm.trans (by decide +kernel)
private theorem w100At003Chunk16 : wChunk 1 3 16 = true := (Fast.chunk_eq 1 3 16).symm.trans (by decide +kernel)
private theorem w100At003Chunk17 : wChunk 1 3 17 = true := (Fast.chunk_eq 1 3 17).symm.trans (by decide +kernel)
private theorem w100At003 : (wTest 1) 3 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17].all (wChunk 1 3) = true
  simp only [List.all_cons,List.all_nil,w100At003Chunk00,w100At003Chunk01,w100At003Chunk02,w100At003Chunk03,w100At003Chunk04,w100At003Chunk05,w100At003Chunk06,w100At003Chunk07,w100At003Chunk08,w100At003Chunk09,w100At003Chunk10,w100At003Chunk11,w100At003Chunk12,w100At003Chunk13,w100At003Chunk14,w100At003Chunk15,w100At003Chunk16,w100At003Chunk17,Bool.and_self]
private theorem w100At004Chunk00 : wChunk 1 4 0 = true := (Fast.chunk_eq 1 4 0).symm.trans (by decide +kernel)
private theorem w100At004Chunk01 : wChunk 1 4 1 = true := (Fast.chunk_eq 1 4 1).symm.trans (by decide +kernel)
private theorem w100At004Chunk02 : wChunk 1 4 2 = true := (Fast.chunk_eq 1 4 2).symm.trans (by decide +kernel)
private theorem w100At004Chunk03 : wChunk 1 4 3 = true := (Fast.chunk_eq 1 4 3).symm.trans (by decide +kernel)
private theorem w100At004Chunk04 : wChunk 1 4 4 = true := (Fast.chunk_eq 1 4 4).symm.trans (by decide +kernel)
private theorem w100At004Chunk05 : wChunk 1 4 5 = true := (Fast.chunk_eq 1 4 5).symm.trans (by decide +kernel)
private theorem w100At004Chunk06 : wChunk 1 4 6 = true := (Fast.chunk_eq 1 4 6).symm.trans (by decide +kernel)
private theorem w100At004Chunk07 : wChunk 1 4 7 = true := (Fast.chunk_eq 1 4 7).symm.trans (by decide +kernel)
private theorem w100At004Chunk08 : wChunk 1 4 8 = true := (Fast.chunk_eq 1 4 8).symm.trans (by decide +kernel)
private theorem w100At004Chunk09 : wChunk 1 4 9 = true := (Fast.chunk_eq 1 4 9).symm.trans (by decide +kernel)
private theorem w100At004Chunk10 : wChunk 1 4 10 = true := (Fast.chunk_eq 1 4 10).symm.trans (by decide +kernel)
private theorem w100At004Chunk11 : wChunk 1 4 11 = true := (Fast.chunk_eq 1 4 11).symm.trans (by decide +kernel)
private theorem w100At004Chunk12 : wChunk 1 4 12 = true := (Fast.chunk_eq 1 4 12).symm.trans (by decide +kernel)
private theorem w100At004Chunk13 : wChunk 1 4 13 = true := (Fast.chunk_eq 1 4 13).symm.trans (by decide +kernel)
private theorem w100At004Chunk14 : wChunk 1 4 14 = true := (Fast.chunk_eq 1 4 14).symm.trans (by decide +kernel)
private theorem w100At004Chunk15 : wChunk 1 4 15 = true := (Fast.chunk_eq 1 4 15).symm.trans (by decide +kernel)
private theorem w100At004Chunk16 : wChunk 1 4 16 = true := (Fast.chunk_eq 1 4 16).symm.trans (by decide +kernel)
private theorem w100At004Chunk17 : wChunk 1 4 17 = true := (Fast.chunk_eq 1 4 17).symm.trans (by decide +kernel)
private theorem w100At004 : (wTest 1) 4 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17].all (wChunk 1 4) = true
  simp only [List.all_cons,List.all_nil,w100At004Chunk00,w100At004Chunk01,w100At004Chunk02,w100At004Chunk03,w100At004Chunk04,w100At004Chunk05,w100At004Chunk06,w100At004Chunk07,w100At004Chunk08,w100At004Chunk09,w100At004Chunk10,w100At004Chunk11,w100At004Chunk12,w100At004Chunk13,w100At004Chunk14,w100At004Chunk15,w100At004Chunk16,w100At004Chunk17,Bool.and_self]
private theorem w100At005Chunk00 : wChunk 1 5 0 = true := (Fast.chunk_eq 1 5 0).symm.trans (by decide +kernel)
private theorem w100At005Chunk01 : wChunk 1 5 1 = true := (Fast.chunk_eq 1 5 1).symm.trans (by decide +kernel)
private theorem w100At005Chunk02 : wChunk 1 5 2 = true := (Fast.chunk_eq 1 5 2).symm.trans (by decide +kernel)
private theorem w100At005Chunk03 : wChunk 1 5 3 = true := (Fast.chunk_eq 1 5 3).symm.trans (by decide +kernel)
private theorem w100At005Chunk04 : wChunk 1 5 4 = true := (Fast.chunk_eq 1 5 4).symm.trans (by decide +kernel)
private theorem w100At005Chunk05 : wChunk 1 5 5 = true := (Fast.chunk_eq 1 5 5).symm.trans (by decide +kernel)
private theorem w100At005Chunk06 : wChunk 1 5 6 = true := (Fast.chunk_eq 1 5 6).symm.trans (by decide +kernel)
private theorem w100At005Chunk07 : wChunk 1 5 7 = true := (Fast.chunk_eq 1 5 7).symm.trans (by decide +kernel)
private theorem w100At005Chunk08 : wChunk 1 5 8 = true := (Fast.chunk_eq 1 5 8).symm.trans (by decide +kernel)
private theorem w100At005Chunk09 : wChunk 1 5 9 = true := (Fast.chunk_eq 1 5 9).symm.trans (by decide +kernel)
private theorem w100At005Chunk10 : wChunk 1 5 10 = true := (Fast.chunk_eq 1 5 10).symm.trans (by decide +kernel)
private theorem w100At005Chunk11 : wChunk 1 5 11 = true := (Fast.chunk_eq 1 5 11).symm.trans (by decide +kernel)
private theorem w100At005Chunk12 : wChunk 1 5 12 = true := (Fast.chunk_eq 1 5 12).symm.trans (by decide +kernel)
private theorem w100At005Chunk13 : wChunk 1 5 13 = true := (Fast.chunk_eq 1 5 13).symm.trans (by decide +kernel)
private theorem w100At005Chunk14 : wChunk 1 5 14 = true := (Fast.chunk_eq 1 5 14).symm.trans (by decide +kernel)
private theorem w100At005Chunk15 : wChunk 1 5 15 = true := (Fast.chunk_eq 1 5 15).symm.trans (by decide +kernel)
private theorem w100At005Chunk16 : wChunk 1 5 16 = true := (Fast.chunk_eq 1 5 16).symm.trans (by decide +kernel)
private theorem w100At005 : (wTest 1) 5 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 1 5) = true
  simp only [List.all_cons,List.all_nil,w100At005Chunk00,w100At005Chunk01,w100At005Chunk02,w100At005Chunk03,w100At005Chunk04,w100At005Chunk05,w100At005Chunk06,w100At005Chunk07,w100At005Chunk08,w100At005Chunk09,w100At005Chunk10,w100At005Chunk11,w100At005Chunk12,w100At005Chunk13,w100At005Chunk14,w100At005Chunk15,w100At005Chunk16,Bool.and_self]
private theorem w100At006Chunk00 : wChunk 1 6 0 = true := (Fast.chunk_eq 1 6 0).symm.trans (by decide +kernel)
private theorem w100At006Chunk01 : wChunk 1 6 1 = true := (Fast.chunk_eq 1 6 1).symm.trans (by decide +kernel)
private theorem w100At006Chunk02 : wChunk 1 6 2 = true := (Fast.chunk_eq 1 6 2).symm.trans (by decide +kernel)
private theorem w100At006Chunk03 : wChunk 1 6 3 = true := (Fast.chunk_eq 1 6 3).symm.trans (by decide +kernel)
private theorem w100At006Chunk04 : wChunk 1 6 4 = true := (Fast.chunk_eq 1 6 4).symm.trans (by decide +kernel)
private theorem w100At006Chunk05 : wChunk 1 6 5 = true := (Fast.chunk_eq 1 6 5).symm.trans (by decide +kernel)
private theorem w100At006Chunk06 : wChunk 1 6 6 = true := (Fast.chunk_eq 1 6 6).symm.trans (by decide +kernel)
private theorem w100At006Chunk07 : wChunk 1 6 7 = true := (Fast.chunk_eq 1 6 7).symm.trans (by decide +kernel)
private theorem w100At006Chunk08 : wChunk 1 6 8 = true := (Fast.chunk_eq 1 6 8).symm.trans (by decide +kernel)
private theorem w100At006Chunk09 : wChunk 1 6 9 = true := (Fast.chunk_eq 1 6 9).symm.trans (by decide +kernel)
private theorem w100At006Chunk10 : wChunk 1 6 10 = true := (Fast.chunk_eq 1 6 10).symm.trans (by decide +kernel)
private theorem w100At006Chunk11 : wChunk 1 6 11 = true := (Fast.chunk_eq 1 6 11).symm.trans (by decide +kernel)
private theorem w100At006Chunk12 : wChunk 1 6 12 = true := (Fast.chunk_eq 1 6 12).symm.trans (by decide +kernel)
private theorem w100At006Chunk13 : wChunk 1 6 13 = true := (Fast.chunk_eq 1 6 13).symm.trans (by decide +kernel)
private theorem w100At006Chunk14 : wChunk 1 6 14 = true := (Fast.chunk_eq 1 6 14).symm.trans (by decide +kernel)
private theorem w100At006Chunk15 : wChunk 1 6 15 = true := (Fast.chunk_eq 1 6 15).symm.trans (by decide +kernel)
private theorem w100At006Chunk16 : wChunk 1 6 16 = true := (Fast.chunk_eq 1 6 16).symm.trans (by decide +kernel)
private theorem w100At006 : (wTest 1) 6 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 1 6) = true
  simp only [List.all_cons,List.all_nil,w100At006Chunk00,w100At006Chunk01,w100At006Chunk02,w100At006Chunk03,w100At006Chunk04,w100At006Chunk05,w100At006Chunk06,w100At006Chunk07,w100At006Chunk08,w100At006Chunk09,w100At006Chunk10,w100At006Chunk11,w100At006Chunk12,w100At006Chunk13,w100At006Chunk14,w100At006Chunk15,w100At006Chunk16,Bool.and_self]
private theorem w100At007Chunk00 : wChunk 1 7 0 = true := (Fast.chunk_eq 1 7 0).symm.trans (by decide +kernel)
private theorem w100At007Chunk01 : wChunk 1 7 1 = true := (Fast.chunk_eq 1 7 1).symm.trans (by decide +kernel)
private theorem w100At007Chunk02 : wChunk 1 7 2 = true := (Fast.chunk_eq 1 7 2).symm.trans (by decide +kernel)
private theorem w100At007Chunk03 : wChunk 1 7 3 = true := (Fast.chunk_eq 1 7 3).symm.trans (by decide +kernel)
private theorem w100At007Chunk04 : wChunk 1 7 4 = true := (Fast.chunk_eq 1 7 4).symm.trans (by decide +kernel)
private theorem w100At007Chunk05 : wChunk 1 7 5 = true := (Fast.chunk_eq 1 7 5).symm.trans (by decide +kernel)
private theorem w100At007Chunk06 : wChunk 1 7 6 = true := (Fast.chunk_eq 1 7 6).symm.trans (by decide +kernel)
private theorem w100At007Chunk07 : wChunk 1 7 7 = true := (Fast.chunk_eq 1 7 7).symm.trans (by decide +kernel)
private theorem w100At007Chunk08 : wChunk 1 7 8 = true := (Fast.chunk_eq 1 7 8).symm.trans (by decide +kernel)
private theorem w100At007Chunk09 : wChunk 1 7 9 = true := (Fast.chunk_eq 1 7 9).symm.trans (by decide +kernel)
private theorem w100At007Chunk10 : wChunk 1 7 10 = true := (Fast.chunk_eq 1 7 10).symm.trans (by decide +kernel)
private theorem w100At007Chunk11 : wChunk 1 7 11 = true := (Fast.chunk_eq 1 7 11).symm.trans (by decide +kernel)
private theorem w100At007Chunk12 : wChunk 1 7 12 = true := (Fast.chunk_eq 1 7 12).symm.trans (by decide +kernel)
private theorem w100At007Chunk13 : wChunk 1 7 13 = true := (Fast.chunk_eq 1 7 13).symm.trans (by decide +kernel)
private theorem w100At007Chunk14 : wChunk 1 7 14 = true := (Fast.chunk_eq 1 7 14).symm.trans (by decide +kernel)
private theorem w100At007Chunk15 : wChunk 1 7 15 = true := (Fast.chunk_eq 1 7 15).symm.trans (by decide +kernel)
private theorem w100At007Chunk16 : wChunk 1 7 16 = true := (Fast.chunk_eq 1 7 16).symm.trans (by decide +kernel)
private theorem w100At007 : (wTest 1) 7 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 1 7) = true
  simp only [List.all_cons,List.all_nil,w100At007Chunk00,w100At007Chunk01,w100At007Chunk02,w100At007Chunk03,w100At007Chunk04,w100At007Chunk05,w100At007Chunk06,w100At007Chunk07,w100At007Chunk08,w100At007Chunk09,w100At007Chunk10,w100At007Chunk11,w100At007Chunk12,w100At007Chunk13,w100At007Chunk14,w100At007Chunk15,w100At007Chunk16,Bool.and_self]
private theorem w100At008Chunk00 : wChunk 1 8 0 = true := (Fast.chunk_eq 1 8 0).symm.trans (by decide +kernel)
private theorem w100At008Chunk01 : wChunk 1 8 1 = true := (Fast.chunk_eq 1 8 1).symm.trans (by decide +kernel)
private theorem w100At008Chunk02 : wChunk 1 8 2 = true := (Fast.chunk_eq 1 8 2).symm.trans (by decide +kernel)
private theorem w100At008Chunk03 : wChunk 1 8 3 = true := (Fast.chunk_eq 1 8 3).symm.trans (by decide +kernel)
private theorem w100At008Chunk04 : wChunk 1 8 4 = true := (Fast.chunk_eq 1 8 4).symm.trans (by decide +kernel)
private theorem w100At008Chunk05 : wChunk 1 8 5 = true := (Fast.chunk_eq 1 8 5).symm.trans (by decide +kernel)
private theorem w100At008Chunk06 : wChunk 1 8 6 = true := (Fast.chunk_eq 1 8 6).symm.trans (by decide +kernel)
private theorem w100At008Chunk07 : wChunk 1 8 7 = true := (Fast.chunk_eq 1 8 7).symm.trans (by decide +kernel)
private theorem w100At008Chunk08 : wChunk 1 8 8 = true := (Fast.chunk_eq 1 8 8).symm.trans (by decide +kernel)
private theorem w100At008Chunk09 : wChunk 1 8 9 = true := (Fast.chunk_eq 1 8 9).symm.trans (by decide +kernel)
private theorem w100At008Chunk10 : wChunk 1 8 10 = true := (Fast.chunk_eq 1 8 10).symm.trans (by decide +kernel)
private theorem w100At008Chunk11 : wChunk 1 8 11 = true := (Fast.chunk_eq 1 8 11).symm.trans (by decide +kernel)
private theorem w100At008Chunk12 : wChunk 1 8 12 = true := (Fast.chunk_eq 1 8 12).symm.trans (by decide +kernel)
private theorem w100At008Chunk13 : wChunk 1 8 13 = true := (Fast.chunk_eq 1 8 13).symm.trans (by decide +kernel)
private theorem w100At008Chunk14 : wChunk 1 8 14 = true := (Fast.chunk_eq 1 8 14).symm.trans (by decide +kernel)
private theorem w100At008Chunk15 : wChunk 1 8 15 = true := (Fast.chunk_eq 1 8 15).symm.trans (by decide +kernel)
private theorem w100At008Chunk16 : wChunk 1 8 16 = true := (Fast.chunk_eq 1 8 16).symm.trans (by decide +kernel)
private theorem w100At008 : (wTest 1) 8 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 1 8) = true
  simp only [List.all_cons,List.all_nil,w100At008Chunk00,w100At008Chunk01,w100At008Chunk02,w100At008Chunk03,w100At008Chunk04,w100At008Chunk05,w100At008Chunk06,w100At008Chunk07,w100At008Chunk08,w100At008Chunk09,w100At008Chunk10,w100At008Chunk11,w100At008Chunk12,w100At008Chunk13,w100At008Chunk14,w100At008Chunk15,w100At008Chunk16,Bool.and_self]
theorem w100Pass : w100Ids.all (wTest 1) = true := by
  simp only [w100Ids,List.all_cons,List.all_nil,w100At000,w100At001,w100At002,w100At003,w100At004,w100At005,w100At006,w100At007,w100At008,Bool.and_self]

end Frankl.Certificate.Data
