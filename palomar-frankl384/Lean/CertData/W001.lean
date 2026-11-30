module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w001Ids : List ℕ := [9,10,11,12,13,14,15,16,17]
private theorem w001At009Chunk00 : wChunk 0 9 0 = true := (Fast.chunk_eq 0 9 0).symm.trans (by decide +kernel)
private theorem w001At009Chunk01 : wChunk 0 9 1 = true := (Fast.chunk_eq 0 9 1).symm.trans (by decide +kernel)
private theorem w001At009Chunk02 : wChunk 0 9 2 = true := (Fast.chunk_eq 0 9 2).symm.trans (by decide +kernel)
private theorem w001At009Chunk03 : wChunk 0 9 3 = true := (Fast.chunk_eq 0 9 3).symm.trans (by decide +kernel)
private theorem w001At009Chunk04 : wChunk 0 9 4 = true := (Fast.chunk_eq 0 9 4).symm.trans (by decide +kernel)
private theorem w001At009Chunk05 : wChunk 0 9 5 = true := (Fast.chunk_eq 0 9 5).symm.trans (by decide +kernel)
private theorem w001At009Chunk06 : wChunk 0 9 6 = true := (Fast.chunk_eq 0 9 6).symm.trans (by decide +kernel)
private theorem w001At009Chunk07 : wChunk 0 9 7 = true := (Fast.chunk_eq 0 9 7).symm.trans (by decide +kernel)
private theorem w001At009Chunk08 : wChunk 0 9 8 = true := (Fast.chunk_eq 0 9 8).symm.trans (by decide +kernel)
private theorem w001At009Chunk09 : wChunk 0 9 9 = true := (Fast.chunk_eq 0 9 9).symm.trans (by decide +kernel)
private theorem w001At009Chunk10 : wChunk 0 9 10 = true := (Fast.chunk_eq 0 9 10).symm.trans (by decide +kernel)
private theorem w001At009Chunk11 : wChunk 0 9 11 = true := (Fast.chunk_eq 0 9 11).symm.trans (by decide +kernel)
private theorem w001At009Chunk12 : wChunk 0 9 12 = true := (Fast.chunk_eq 0 9 12).symm.trans (by decide +kernel)
private theorem w001At009Chunk13 : wChunk 0 9 13 = true := (Fast.chunk_eq 0 9 13).symm.trans (by decide +kernel)
private theorem w001At009Chunk14 : wChunk 0 9 14 = true := (Fast.chunk_eq 0 9 14).symm.trans (by decide +kernel)
private theorem w001At009Chunk15 : wChunk 0 9 15 = true := (Fast.chunk_eq 0 9 15).symm.trans (by decide +kernel)
private theorem w001At009Chunk16 : wChunk 0 9 16 = true := (Fast.chunk_eq 0 9 16).symm.trans (by decide +kernel)
private theorem w001At009 : (wTest 0) 9 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 0 9) = true
  simp only [List.all_cons,List.all_nil,w001At009Chunk00,w001At009Chunk01,w001At009Chunk02,w001At009Chunk03,w001At009Chunk04,w001At009Chunk05,w001At009Chunk06,w001At009Chunk07,w001At009Chunk08,w001At009Chunk09,w001At009Chunk10,w001At009Chunk11,w001At009Chunk12,w001At009Chunk13,w001At009Chunk14,w001At009Chunk15,w001At009Chunk16,Bool.and_self]
private theorem w001At010Chunk00 : wChunk 0 10 0 = true := (Fast.chunk_eq 0 10 0).symm.trans (by decide +kernel)
private theorem w001At010Chunk01 : wChunk 0 10 1 = true := (Fast.chunk_eq 0 10 1).symm.trans (by decide +kernel)
private theorem w001At010Chunk02 : wChunk 0 10 2 = true := (Fast.chunk_eq 0 10 2).symm.trans (by decide +kernel)
private theorem w001At010Chunk03 : wChunk 0 10 3 = true := (Fast.chunk_eq 0 10 3).symm.trans (by decide +kernel)
private theorem w001At010Chunk04 : wChunk 0 10 4 = true := (Fast.chunk_eq 0 10 4).symm.trans (by decide +kernel)
private theorem w001At010Chunk05 : wChunk 0 10 5 = true := (Fast.chunk_eq 0 10 5).symm.trans (by decide +kernel)
private theorem w001At010Chunk06 : wChunk 0 10 6 = true := (Fast.chunk_eq 0 10 6).symm.trans (by decide +kernel)
private theorem w001At010Chunk07 : wChunk 0 10 7 = true := (Fast.chunk_eq 0 10 7).symm.trans (by decide +kernel)
private theorem w001At010Chunk08 : wChunk 0 10 8 = true := (Fast.chunk_eq 0 10 8).symm.trans (by decide +kernel)
private theorem w001At010Chunk09 : wChunk 0 10 9 = true := (Fast.chunk_eq 0 10 9).symm.trans (by decide +kernel)
private theorem w001At010Chunk10 : wChunk 0 10 10 = true := (Fast.chunk_eq 0 10 10).symm.trans (by decide +kernel)
private theorem w001At010Chunk11 : wChunk 0 10 11 = true := (Fast.chunk_eq 0 10 11).symm.trans (by decide +kernel)
private theorem w001At010Chunk12 : wChunk 0 10 12 = true := (Fast.chunk_eq 0 10 12).symm.trans (by decide +kernel)
private theorem w001At010Chunk13 : wChunk 0 10 13 = true := (Fast.chunk_eq 0 10 13).symm.trans (by decide +kernel)
private theorem w001At010Chunk14 : wChunk 0 10 14 = true := (Fast.chunk_eq 0 10 14).symm.trans (by decide +kernel)
private theorem w001At010Chunk15 : wChunk 0 10 15 = true := (Fast.chunk_eq 0 10 15).symm.trans (by decide +kernel)
private theorem w001At010Chunk16 : wChunk 0 10 16 = true := (Fast.chunk_eq 0 10 16).symm.trans (by decide +kernel)
private theorem w001At010 : (wTest 0) 10 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 0 10) = true
  simp only [List.all_cons,List.all_nil,w001At010Chunk00,w001At010Chunk01,w001At010Chunk02,w001At010Chunk03,w001At010Chunk04,w001At010Chunk05,w001At010Chunk06,w001At010Chunk07,w001At010Chunk08,w001At010Chunk09,w001At010Chunk10,w001At010Chunk11,w001At010Chunk12,w001At010Chunk13,w001At010Chunk14,w001At010Chunk15,w001At010Chunk16,Bool.and_self]
private theorem w001At011Chunk00 : wChunk 0 11 0 = true := (Fast.chunk_eq 0 11 0).symm.trans (by decide +kernel)
private theorem w001At011Chunk01 : wChunk 0 11 1 = true := (Fast.chunk_eq 0 11 1).symm.trans (by decide +kernel)
private theorem w001At011Chunk02 : wChunk 0 11 2 = true := (Fast.chunk_eq 0 11 2).symm.trans (by decide +kernel)
private theorem w001At011Chunk03 : wChunk 0 11 3 = true := (Fast.chunk_eq 0 11 3).symm.trans (by decide +kernel)
private theorem w001At011Chunk04 : wChunk 0 11 4 = true := (Fast.chunk_eq 0 11 4).symm.trans (by decide +kernel)
private theorem w001At011Chunk05 : wChunk 0 11 5 = true := (Fast.chunk_eq 0 11 5).symm.trans (by decide +kernel)
private theorem w001At011Chunk06 : wChunk 0 11 6 = true := (Fast.chunk_eq 0 11 6).symm.trans (by decide +kernel)
private theorem w001At011Chunk07 : wChunk 0 11 7 = true := (Fast.chunk_eq 0 11 7).symm.trans (by decide +kernel)
private theorem w001At011Chunk08 : wChunk 0 11 8 = true := (Fast.chunk_eq 0 11 8).symm.trans (by decide +kernel)
private theorem w001At011Chunk09 : wChunk 0 11 9 = true := (Fast.chunk_eq 0 11 9).symm.trans (by decide +kernel)
private theorem w001At011Chunk10 : wChunk 0 11 10 = true := (Fast.chunk_eq 0 11 10).symm.trans (by decide +kernel)
private theorem w001At011Chunk11 : wChunk 0 11 11 = true := (Fast.chunk_eq 0 11 11).symm.trans (by decide +kernel)
private theorem w001At011Chunk12 : wChunk 0 11 12 = true := (Fast.chunk_eq 0 11 12).symm.trans (by decide +kernel)
private theorem w001At011Chunk13 : wChunk 0 11 13 = true := (Fast.chunk_eq 0 11 13).symm.trans (by decide +kernel)
private theorem w001At011Chunk14 : wChunk 0 11 14 = true := (Fast.chunk_eq 0 11 14).symm.trans (by decide +kernel)
private theorem w001At011Chunk15 : wChunk 0 11 15 = true := (Fast.chunk_eq 0 11 15).symm.trans (by decide +kernel)
private theorem w001At011Chunk16 : wChunk 0 11 16 = true := (Fast.chunk_eq 0 11 16).symm.trans (by decide +kernel)
private theorem w001At011 : (wTest 0) 11 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 0 11) = true
  simp only [List.all_cons,List.all_nil,w001At011Chunk00,w001At011Chunk01,w001At011Chunk02,w001At011Chunk03,w001At011Chunk04,w001At011Chunk05,w001At011Chunk06,w001At011Chunk07,w001At011Chunk08,w001At011Chunk09,w001At011Chunk10,w001At011Chunk11,w001At011Chunk12,w001At011Chunk13,w001At011Chunk14,w001At011Chunk15,w001At011Chunk16,Bool.and_self]
private theorem w001At012Chunk00 : wChunk 0 12 0 = true := (Fast.chunk_eq 0 12 0).symm.trans (by decide +kernel)
private theorem w001At012Chunk01 : wChunk 0 12 1 = true := (Fast.chunk_eq 0 12 1).symm.trans (by decide +kernel)
private theorem w001At012Chunk02 : wChunk 0 12 2 = true := (Fast.chunk_eq 0 12 2).symm.trans (by decide +kernel)
private theorem w001At012Chunk03 : wChunk 0 12 3 = true := (Fast.chunk_eq 0 12 3).symm.trans (by decide +kernel)
private theorem w001At012Chunk04 : wChunk 0 12 4 = true := (Fast.chunk_eq 0 12 4).symm.trans (by decide +kernel)
private theorem w001At012Chunk05 : wChunk 0 12 5 = true := (Fast.chunk_eq 0 12 5).symm.trans (by decide +kernel)
private theorem w001At012Chunk06 : wChunk 0 12 6 = true := (Fast.chunk_eq 0 12 6).symm.trans (by decide +kernel)
private theorem w001At012Chunk07 : wChunk 0 12 7 = true := (Fast.chunk_eq 0 12 7).symm.trans (by decide +kernel)
private theorem w001At012Chunk08 : wChunk 0 12 8 = true := (Fast.chunk_eq 0 12 8).symm.trans (by decide +kernel)
private theorem w001At012Chunk09 : wChunk 0 12 9 = true := (Fast.chunk_eq 0 12 9).symm.trans (by decide +kernel)
private theorem w001At012Chunk10 : wChunk 0 12 10 = true := (Fast.chunk_eq 0 12 10).symm.trans (by decide +kernel)
private theorem w001At012Chunk11 : wChunk 0 12 11 = true := (Fast.chunk_eq 0 12 11).symm.trans (by decide +kernel)
private theorem w001At012Chunk12 : wChunk 0 12 12 = true := (Fast.chunk_eq 0 12 12).symm.trans (by decide +kernel)
private theorem w001At012Chunk13 : wChunk 0 12 13 = true := (Fast.chunk_eq 0 12 13).symm.trans (by decide +kernel)
private theorem w001At012Chunk14 : wChunk 0 12 14 = true := (Fast.chunk_eq 0 12 14).symm.trans (by decide +kernel)
private theorem w001At012Chunk15 : wChunk 0 12 15 = true := (Fast.chunk_eq 0 12 15).symm.trans (by decide +kernel)
private theorem w001At012Chunk16 : wChunk 0 12 16 = true := (Fast.chunk_eq 0 12 16).symm.trans (by decide +kernel)
private theorem w001At012 : (wTest 0) 12 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 0 12) = true
  simp only [List.all_cons,List.all_nil,w001At012Chunk00,w001At012Chunk01,w001At012Chunk02,w001At012Chunk03,w001At012Chunk04,w001At012Chunk05,w001At012Chunk06,w001At012Chunk07,w001At012Chunk08,w001At012Chunk09,w001At012Chunk10,w001At012Chunk11,w001At012Chunk12,w001At012Chunk13,w001At012Chunk14,w001At012Chunk15,w001At012Chunk16,Bool.and_self]
private theorem w001At013Chunk00 : wChunk 0 13 0 = true := (Fast.chunk_eq 0 13 0).symm.trans (by decide +kernel)
private theorem w001At013Chunk01 : wChunk 0 13 1 = true := (Fast.chunk_eq 0 13 1).symm.trans (by decide +kernel)
private theorem w001At013Chunk02 : wChunk 0 13 2 = true := (Fast.chunk_eq 0 13 2).symm.trans (by decide +kernel)
private theorem w001At013Chunk03 : wChunk 0 13 3 = true := (Fast.chunk_eq 0 13 3).symm.trans (by decide +kernel)
private theorem w001At013Chunk04 : wChunk 0 13 4 = true := (Fast.chunk_eq 0 13 4).symm.trans (by decide +kernel)
private theorem w001At013Chunk05 : wChunk 0 13 5 = true := (Fast.chunk_eq 0 13 5).symm.trans (by decide +kernel)
private theorem w001At013Chunk06 : wChunk 0 13 6 = true := (Fast.chunk_eq 0 13 6).symm.trans (by decide +kernel)
private theorem w001At013Chunk07 : wChunk 0 13 7 = true := (Fast.chunk_eq 0 13 7).symm.trans (by decide +kernel)
private theorem w001At013Chunk08 : wChunk 0 13 8 = true := (Fast.chunk_eq 0 13 8).symm.trans (by decide +kernel)
private theorem w001At013Chunk09 : wChunk 0 13 9 = true := (Fast.chunk_eq 0 13 9).symm.trans (by decide +kernel)
private theorem w001At013Chunk10 : wChunk 0 13 10 = true := (Fast.chunk_eq 0 13 10).symm.trans (by decide +kernel)
private theorem w001At013Chunk11 : wChunk 0 13 11 = true := (Fast.chunk_eq 0 13 11).symm.trans (by decide +kernel)
private theorem w001At013Chunk12 : wChunk 0 13 12 = true := (Fast.chunk_eq 0 13 12).symm.trans (by decide +kernel)
private theorem w001At013Chunk13 : wChunk 0 13 13 = true := (Fast.chunk_eq 0 13 13).symm.trans (by decide +kernel)
private theorem w001At013Chunk14 : wChunk 0 13 14 = true := (Fast.chunk_eq 0 13 14).symm.trans (by decide +kernel)
private theorem w001At013Chunk15 : wChunk 0 13 15 = true := (Fast.chunk_eq 0 13 15).symm.trans (by decide +kernel)
private theorem w001At013 : (wTest 0) 13 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 0 13) = true
  simp only [List.all_cons,List.all_nil,w001At013Chunk00,w001At013Chunk01,w001At013Chunk02,w001At013Chunk03,w001At013Chunk04,w001At013Chunk05,w001At013Chunk06,w001At013Chunk07,w001At013Chunk08,w001At013Chunk09,w001At013Chunk10,w001At013Chunk11,w001At013Chunk12,w001At013Chunk13,w001At013Chunk14,w001At013Chunk15,Bool.and_self]
private theorem w001At014Chunk00 : wChunk 0 14 0 = true := (Fast.chunk_eq 0 14 0).symm.trans (by decide +kernel)
private theorem w001At014Chunk01 : wChunk 0 14 1 = true := (Fast.chunk_eq 0 14 1).symm.trans (by decide +kernel)
private theorem w001At014Chunk02 : wChunk 0 14 2 = true := (Fast.chunk_eq 0 14 2).symm.trans (by decide +kernel)
private theorem w001At014Chunk03 : wChunk 0 14 3 = true := (Fast.chunk_eq 0 14 3).symm.trans (by decide +kernel)
private theorem w001At014Chunk04 : wChunk 0 14 4 = true := (Fast.chunk_eq 0 14 4).symm.trans (by decide +kernel)
private theorem w001At014Chunk05 : wChunk 0 14 5 = true := (Fast.chunk_eq 0 14 5).symm.trans (by decide +kernel)
private theorem w001At014Chunk06 : wChunk 0 14 6 = true := (Fast.chunk_eq 0 14 6).symm.trans (by decide +kernel)
private theorem w001At014Chunk07 : wChunk 0 14 7 = true := (Fast.chunk_eq 0 14 7).symm.trans (by decide +kernel)
private theorem w001At014Chunk08 : wChunk 0 14 8 = true := (Fast.chunk_eq 0 14 8).symm.trans (by decide +kernel)
private theorem w001At014Chunk09 : wChunk 0 14 9 = true := (Fast.chunk_eq 0 14 9).symm.trans (by decide +kernel)
private theorem w001At014Chunk10 : wChunk 0 14 10 = true := (Fast.chunk_eq 0 14 10).symm.trans (by decide +kernel)
private theorem w001At014Chunk11 : wChunk 0 14 11 = true := (Fast.chunk_eq 0 14 11).symm.trans (by decide +kernel)
private theorem w001At014Chunk12 : wChunk 0 14 12 = true := (Fast.chunk_eq 0 14 12).symm.trans (by decide +kernel)
private theorem w001At014Chunk13 : wChunk 0 14 13 = true := (Fast.chunk_eq 0 14 13).symm.trans (by decide +kernel)
private theorem w001At014Chunk14 : wChunk 0 14 14 = true := (Fast.chunk_eq 0 14 14).symm.trans (by decide +kernel)
private theorem w001At014Chunk15 : wChunk 0 14 15 = true := (Fast.chunk_eq 0 14 15).symm.trans (by decide +kernel)
private theorem w001At014 : (wTest 0) 14 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 0 14) = true
  simp only [List.all_cons,List.all_nil,w001At014Chunk00,w001At014Chunk01,w001At014Chunk02,w001At014Chunk03,w001At014Chunk04,w001At014Chunk05,w001At014Chunk06,w001At014Chunk07,w001At014Chunk08,w001At014Chunk09,w001At014Chunk10,w001At014Chunk11,w001At014Chunk12,w001At014Chunk13,w001At014Chunk14,w001At014Chunk15,Bool.and_self]
private theorem w001At015Chunk00 : wChunk 0 15 0 = true := (Fast.chunk_eq 0 15 0).symm.trans (by decide +kernel)
private theorem w001At015Chunk01 : wChunk 0 15 1 = true := (Fast.chunk_eq 0 15 1).symm.trans (by decide +kernel)
private theorem w001At015Chunk02 : wChunk 0 15 2 = true := (Fast.chunk_eq 0 15 2).symm.trans (by decide +kernel)
private theorem w001At015Chunk03 : wChunk 0 15 3 = true := (Fast.chunk_eq 0 15 3).symm.trans (by decide +kernel)
private theorem w001At015Chunk04 : wChunk 0 15 4 = true := (Fast.chunk_eq 0 15 4).symm.trans (by decide +kernel)
private theorem w001At015Chunk05 : wChunk 0 15 5 = true := (Fast.chunk_eq 0 15 5).symm.trans (by decide +kernel)
private theorem w001At015Chunk06 : wChunk 0 15 6 = true := (Fast.chunk_eq 0 15 6).symm.trans (by decide +kernel)
private theorem w001At015Chunk07 : wChunk 0 15 7 = true := (Fast.chunk_eq 0 15 7).symm.trans (by decide +kernel)
private theorem w001At015Chunk08 : wChunk 0 15 8 = true := (Fast.chunk_eq 0 15 8).symm.trans (by decide +kernel)
private theorem w001At015Chunk09 : wChunk 0 15 9 = true := (Fast.chunk_eq 0 15 9).symm.trans (by decide +kernel)
private theorem w001At015Chunk10 : wChunk 0 15 10 = true := (Fast.chunk_eq 0 15 10).symm.trans (by decide +kernel)
private theorem w001At015Chunk11 : wChunk 0 15 11 = true := (Fast.chunk_eq 0 15 11).symm.trans (by decide +kernel)
private theorem w001At015Chunk12 : wChunk 0 15 12 = true := (Fast.chunk_eq 0 15 12).symm.trans (by decide +kernel)
private theorem w001At015Chunk13 : wChunk 0 15 13 = true := (Fast.chunk_eq 0 15 13).symm.trans (by decide +kernel)
private theorem w001At015Chunk14 : wChunk 0 15 14 = true := (Fast.chunk_eq 0 15 14).symm.trans (by decide +kernel)
private theorem w001At015Chunk15 : wChunk 0 15 15 = true := (Fast.chunk_eq 0 15 15).symm.trans (by decide +kernel)
private theorem w001At015 : (wTest 0) 15 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 0 15) = true
  simp only [List.all_cons,List.all_nil,w001At015Chunk00,w001At015Chunk01,w001At015Chunk02,w001At015Chunk03,w001At015Chunk04,w001At015Chunk05,w001At015Chunk06,w001At015Chunk07,w001At015Chunk08,w001At015Chunk09,w001At015Chunk10,w001At015Chunk11,w001At015Chunk12,w001At015Chunk13,w001At015Chunk14,w001At015Chunk15,Bool.and_self]
private theorem w001At016Chunk00 : wChunk 0 16 0 = true := (Fast.chunk_eq 0 16 0).symm.trans (by decide +kernel)
private theorem w001At016Chunk01 : wChunk 0 16 1 = true := (Fast.chunk_eq 0 16 1).symm.trans (by decide +kernel)
private theorem w001At016Chunk02 : wChunk 0 16 2 = true := (Fast.chunk_eq 0 16 2).symm.trans (by decide +kernel)
private theorem w001At016Chunk03 : wChunk 0 16 3 = true := (Fast.chunk_eq 0 16 3).symm.trans (by decide +kernel)
private theorem w001At016Chunk04 : wChunk 0 16 4 = true := (Fast.chunk_eq 0 16 4).symm.trans (by decide +kernel)
private theorem w001At016Chunk05 : wChunk 0 16 5 = true := (Fast.chunk_eq 0 16 5).symm.trans (by decide +kernel)
private theorem w001At016Chunk06 : wChunk 0 16 6 = true := (Fast.chunk_eq 0 16 6).symm.trans (by decide +kernel)
private theorem w001At016Chunk07 : wChunk 0 16 7 = true := (Fast.chunk_eq 0 16 7).symm.trans (by decide +kernel)
private theorem w001At016Chunk08 : wChunk 0 16 8 = true := (Fast.chunk_eq 0 16 8).symm.trans (by decide +kernel)
private theorem w001At016Chunk09 : wChunk 0 16 9 = true := (Fast.chunk_eq 0 16 9).symm.trans (by decide +kernel)
private theorem w001At016Chunk10 : wChunk 0 16 10 = true := (Fast.chunk_eq 0 16 10).symm.trans (by decide +kernel)
private theorem w001At016Chunk11 : wChunk 0 16 11 = true := (Fast.chunk_eq 0 16 11).symm.trans (by decide +kernel)
private theorem w001At016Chunk12 : wChunk 0 16 12 = true := (Fast.chunk_eq 0 16 12).symm.trans (by decide +kernel)
private theorem w001At016Chunk13 : wChunk 0 16 13 = true := (Fast.chunk_eq 0 16 13).symm.trans (by decide +kernel)
private theorem w001At016Chunk14 : wChunk 0 16 14 = true := (Fast.chunk_eq 0 16 14).symm.trans (by decide +kernel)
private theorem w001At016Chunk15 : wChunk 0 16 15 = true := (Fast.chunk_eq 0 16 15).symm.trans (by decide +kernel)
private theorem w001At016 : (wTest 0) 16 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 0 16) = true
  simp only [List.all_cons,List.all_nil,w001At016Chunk00,w001At016Chunk01,w001At016Chunk02,w001At016Chunk03,w001At016Chunk04,w001At016Chunk05,w001At016Chunk06,w001At016Chunk07,w001At016Chunk08,w001At016Chunk09,w001At016Chunk10,w001At016Chunk11,w001At016Chunk12,w001At016Chunk13,w001At016Chunk14,w001At016Chunk15,Bool.and_self]
private theorem w001At017Chunk00 : wChunk 0 17 0 = true := (Fast.chunk_eq 0 17 0).symm.trans (by decide +kernel)
private theorem w001At017Chunk01 : wChunk 0 17 1 = true := (Fast.chunk_eq 0 17 1).symm.trans (by decide +kernel)
private theorem w001At017Chunk02 : wChunk 0 17 2 = true := (Fast.chunk_eq 0 17 2).symm.trans (by decide +kernel)
private theorem w001At017Chunk03 : wChunk 0 17 3 = true := (Fast.chunk_eq 0 17 3).symm.trans (by decide +kernel)
private theorem w001At017Chunk04 : wChunk 0 17 4 = true := (Fast.chunk_eq 0 17 4).symm.trans (by decide +kernel)
private theorem w001At017Chunk05 : wChunk 0 17 5 = true := (Fast.chunk_eq 0 17 5).symm.trans (by decide +kernel)
private theorem w001At017Chunk06 : wChunk 0 17 6 = true := (Fast.chunk_eq 0 17 6).symm.trans (by decide +kernel)
private theorem w001At017Chunk07 : wChunk 0 17 7 = true := (Fast.chunk_eq 0 17 7).symm.trans (by decide +kernel)
private theorem w001At017Chunk08 : wChunk 0 17 8 = true := (Fast.chunk_eq 0 17 8).symm.trans (by decide +kernel)
private theorem w001At017Chunk09 : wChunk 0 17 9 = true := (Fast.chunk_eq 0 17 9).symm.trans (by decide +kernel)
private theorem w001At017Chunk10 : wChunk 0 17 10 = true := (Fast.chunk_eq 0 17 10).symm.trans (by decide +kernel)
private theorem w001At017Chunk11 : wChunk 0 17 11 = true := (Fast.chunk_eq 0 17 11).symm.trans (by decide +kernel)
private theorem w001At017Chunk12 : wChunk 0 17 12 = true := (Fast.chunk_eq 0 17 12).symm.trans (by decide +kernel)
private theorem w001At017Chunk13 : wChunk 0 17 13 = true := (Fast.chunk_eq 0 17 13).symm.trans (by decide +kernel)
private theorem w001At017Chunk14 : wChunk 0 17 14 = true := (Fast.chunk_eq 0 17 14).symm.trans (by decide +kernel)
private theorem w001At017Chunk15 : wChunk 0 17 15 = true := (Fast.chunk_eq 0 17 15).symm.trans (by decide +kernel)
private theorem w001At017 : (wTest 0) 17 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 0 17) = true
  simp only [List.all_cons,List.all_nil,w001At017Chunk00,w001At017Chunk01,w001At017Chunk02,w001At017Chunk03,w001At017Chunk04,w001At017Chunk05,w001At017Chunk06,w001At017Chunk07,w001At017Chunk08,w001At017Chunk09,w001At017Chunk10,w001At017Chunk11,w001At017Chunk12,w001At017Chunk13,w001At017Chunk14,w001At017Chunk15,Bool.and_self]
theorem w001Pass : w001Ids.all (wTest 0) = true := by
  simp only [w001Ids,List.all_cons,List.all_nil,w001At009,w001At010,w001At011,w001At012,w001At013,w001At014,w001At015,w001At016,w001At017,Bool.and_self]

end Frankl.Certificate.Data
