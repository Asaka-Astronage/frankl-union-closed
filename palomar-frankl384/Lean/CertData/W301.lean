module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w301Ids : List ℕ := [9,10,11,12,13,14,15,16,17]
private theorem w301At009Chunk00 : wChunk 3 9 0 = true := (Fast.chunk_eq 3 9 0).symm.trans (by decide +kernel)
private theorem w301At009Chunk01 : wChunk 3 9 1 = true := (Fast.chunk_eq 3 9 1).symm.trans (by decide +kernel)
private theorem w301At009Chunk02 : wChunk 3 9 2 = true := (Fast.chunk_eq 3 9 2).symm.trans (by decide +kernel)
private theorem w301At009Chunk03 : wChunk 3 9 3 = true := (Fast.chunk_eq 3 9 3).symm.trans (by decide +kernel)
private theorem w301At009Chunk04 : wChunk 3 9 4 = true := (Fast.chunk_eq 3 9 4).symm.trans (by decide +kernel)
private theorem w301At009Chunk05 : wChunk 3 9 5 = true := (Fast.chunk_eq 3 9 5).symm.trans (by decide +kernel)
private theorem w301At009Chunk06 : wChunk 3 9 6 = true := (Fast.chunk_eq 3 9 6).symm.trans (by decide +kernel)
private theorem w301At009Chunk07 : wChunk 3 9 7 = true := (Fast.chunk_eq 3 9 7).symm.trans (by decide +kernel)
private theorem w301At009Chunk08 : wChunk 3 9 8 = true := (Fast.chunk_eq 3 9 8).symm.trans (by decide +kernel)
private theorem w301At009Chunk09 : wChunk 3 9 9 = true := (Fast.chunk_eq 3 9 9).symm.trans (by decide +kernel)
private theorem w301At009Chunk10 : wChunk 3 9 10 = true := (Fast.chunk_eq 3 9 10).symm.trans (by decide +kernel)
private theorem w301At009Chunk11 : wChunk 3 9 11 = true := (Fast.chunk_eq 3 9 11).symm.trans (by decide +kernel)
private theorem w301At009Chunk12 : wChunk 3 9 12 = true := (Fast.chunk_eq 3 9 12).symm.trans (by decide +kernel)
private theorem w301At009Chunk13 : wChunk 3 9 13 = true := (Fast.chunk_eq 3 9 13).symm.trans (by decide +kernel)
private theorem w301At009Chunk14 : wChunk 3 9 14 = true := (Fast.chunk_eq 3 9 14).symm.trans (by decide +kernel)
private theorem w301At009Chunk15 : wChunk 3 9 15 = true := (Fast.chunk_eq 3 9 15).symm.trans (by decide +kernel)
private theorem w301At009Chunk16 : wChunk 3 9 16 = true := (Fast.chunk_eq 3 9 16).symm.trans (by decide +kernel)
private theorem w301At009 : (wTest 3) 9 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 3 9) = true
  simp only [List.all_cons,List.all_nil,w301At009Chunk00,w301At009Chunk01,w301At009Chunk02,w301At009Chunk03,w301At009Chunk04,w301At009Chunk05,w301At009Chunk06,w301At009Chunk07,w301At009Chunk08,w301At009Chunk09,w301At009Chunk10,w301At009Chunk11,w301At009Chunk12,w301At009Chunk13,w301At009Chunk14,w301At009Chunk15,w301At009Chunk16,Bool.and_self]
private theorem w301At010Chunk00 : wChunk 3 10 0 = true := (Fast.chunk_eq 3 10 0).symm.trans (by decide +kernel)
private theorem w301At010Chunk01 : wChunk 3 10 1 = true := (Fast.chunk_eq 3 10 1).symm.trans (by decide +kernel)
private theorem w301At010Chunk02 : wChunk 3 10 2 = true := (Fast.chunk_eq 3 10 2).symm.trans (by decide +kernel)
private theorem w301At010Chunk03 : wChunk 3 10 3 = true := (Fast.chunk_eq 3 10 3).symm.trans (by decide +kernel)
private theorem w301At010Chunk04 : wChunk 3 10 4 = true := (Fast.chunk_eq 3 10 4).symm.trans (by decide +kernel)
private theorem w301At010Chunk05 : wChunk 3 10 5 = true := (Fast.chunk_eq 3 10 5).symm.trans (by decide +kernel)
private theorem w301At010Chunk06 : wChunk 3 10 6 = true := (Fast.chunk_eq 3 10 6).symm.trans (by decide +kernel)
private theorem w301At010Chunk07 : wChunk 3 10 7 = true := (Fast.chunk_eq 3 10 7).symm.trans (by decide +kernel)
private theorem w301At010Chunk08 : wChunk 3 10 8 = true := (Fast.chunk_eq 3 10 8).symm.trans (by decide +kernel)
private theorem w301At010Chunk09 : wChunk 3 10 9 = true := (Fast.chunk_eq 3 10 9).symm.trans (by decide +kernel)
private theorem w301At010Chunk10 : wChunk 3 10 10 = true := (Fast.chunk_eq 3 10 10).symm.trans (by decide +kernel)
private theorem w301At010Chunk11 : wChunk 3 10 11 = true := (Fast.chunk_eq 3 10 11).symm.trans (by decide +kernel)
private theorem w301At010Chunk12 : wChunk 3 10 12 = true := (Fast.chunk_eq 3 10 12).symm.trans (by decide +kernel)
private theorem w301At010Chunk13 : wChunk 3 10 13 = true := (Fast.chunk_eq 3 10 13).symm.trans (by decide +kernel)
private theorem w301At010Chunk14 : wChunk 3 10 14 = true := (Fast.chunk_eq 3 10 14).symm.trans (by decide +kernel)
private theorem w301At010Chunk15 : wChunk 3 10 15 = true := (Fast.chunk_eq 3 10 15).symm.trans (by decide +kernel)
private theorem w301At010Chunk16 : wChunk 3 10 16 = true := (Fast.chunk_eq 3 10 16).symm.trans (by decide +kernel)
private theorem w301At010 : (wTest 3) 10 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 3 10) = true
  simp only [List.all_cons,List.all_nil,w301At010Chunk00,w301At010Chunk01,w301At010Chunk02,w301At010Chunk03,w301At010Chunk04,w301At010Chunk05,w301At010Chunk06,w301At010Chunk07,w301At010Chunk08,w301At010Chunk09,w301At010Chunk10,w301At010Chunk11,w301At010Chunk12,w301At010Chunk13,w301At010Chunk14,w301At010Chunk15,w301At010Chunk16,Bool.and_self]
private theorem w301At011Chunk00 : wChunk 3 11 0 = true := (Fast.chunk_eq 3 11 0).symm.trans (by decide +kernel)
private theorem w301At011Chunk01 : wChunk 3 11 1 = true := (Fast.chunk_eq 3 11 1).symm.trans (by decide +kernel)
private theorem w301At011Chunk02 : wChunk 3 11 2 = true := (Fast.chunk_eq 3 11 2).symm.trans (by decide +kernel)
private theorem w301At011Chunk03 : wChunk 3 11 3 = true := (Fast.chunk_eq 3 11 3).symm.trans (by decide +kernel)
private theorem w301At011Chunk04 : wChunk 3 11 4 = true := (Fast.chunk_eq 3 11 4).symm.trans (by decide +kernel)
private theorem w301At011Chunk05 : wChunk 3 11 5 = true := (Fast.chunk_eq 3 11 5).symm.trans (by decide +kernel)
private theorem w301At011Chunk06 : wChunk 3 11 6 = true := (Fast.chunk_eq 3 11 6).symm.trans (by decide +kernel)
private theorem w301At011Chunk07 : wChunk 3 11 7 = true := (Fast.chunk_eq 3 11 7).symm.trans (by decide +kernel)
private theorem w301At011Chunk08 : wChunk 3 11 8 = true := (Fast.chunk_eq 3 11 8).symm.trans (by decide +kernel)
private theorem w301At011Chunk09 : wChunk 3 11 9 = true := (Fast.chunk_eq 3 11 9).symm.trans (by decide +kernel)
private theorem w301At011Chunk10 : wChunk 3 11 10 = true := (Fast.chunk_eq 3 11 10).symm.trans (by decide +kernel)
private theorem w301At011Chunk11 : wChunk 3 11 11 = true := (Fast.chunk_eq 3 11 11).symm.trans (by decide +kernel)
private theorem w301At011Chunk12 : wChunk 3 11 12 = true := (Fast.chunk_eq 3 11 12).symm.trans (by decide +kernel)
private theorem w301At011Chunk13 : wChunk 3 11 13 = true := (Fast.chunk_eq 3 11 13).symm.trans (by decide +kernel)
private theorem w301At011Chunk14 : wChunk 3 11 14 = true := (Fast.chunk_eq 3 11 14).symm.trans (by decide +kernel)
private theorem w301At011Chunk15 : wChunk 3 11 15 = true := (Fast.chunk_eq 3 11 15).symm.trans (by decide +kernel)
private theorem w301At011Chunk16 : wChunk 3 11 16 = true := (Fast.chunk_eq 3 11 16).symm.trans (by decide +kernel)
private theorem w301At011 : (wTest 3) 11 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 3 11) = true
  simp only [List.all_cons,List.all_nil,w301At011Chunk00,w301At011Chunk01,w301At011Chunk02,w301At011Chunk03,w301At011Chunk04,w301At011Chunk05,w301At011Chunk06,w301At011Chunk07,w301At011Chunk08,w301At011Chunk09,w301At011Chunk10,w301At011Chunk11,w301At011Chunk12,w301At011Chunk13,w301At011Chunk14,w301At011Chunk15,w301At011Chunk16,Bool.and_self]
private theorem w301At012Chunk00 : wChunk 3 12 0 = true := (Fast.chunk_eq 3 12 0).symm.trans (by decide +kernel)
private theorem w301At012Chunk01 : wChunk 3 12 1 = true := (Fast.chunk_eq 3 12 1).symm.trans (by decide +kernel)
private theorem w301At012Chunk02 : wChunk 3 12 2 = true := (Fast.chunk_eq 3 12 2).symm.trans (by decide +kernel)
private theorem w301At012Chunk03 : wChunk 3 12 3 = true := (Fast.chunk_eq 3 12 3).symm.trans (by decide +kernel)
private theorem w301At012Chunk04 : wChunk 3 12 4 = true := (Fast.chunk_eq 3 12 4).symm.trans (by decide +kernel)
private theorem w301At012Chunk05 : wChunk 3 12 5 = true := (Fast.chunk_eq 3 12 5).symm.trans (by decide +kernel)
private theorem w301At012Chunk06 : wChunk 3 12 6 = true := (Fast.chunk_eq 3 12 6).symm.trans (by decide +kernel)
private theorem w301At012Chunk07 : wChunk 3 12 7 = true := (Fast.chunk_eq 3 12 7).symm.trans (by decide +kernel)
private theorem w301At012Chunk08 : wChunk 3 12 8 = true := (Fast.chunk_eq 3 12 8).symm.trans (by decide +kernel)
private theorem w301At012Chunk09 : wChunk 3 12 9 = true := (Fast.chunk_eq 3 12 9).symm.trans (by decide +kernel)
private theorem w301At012Chunk10 : wChunk 3 12 10 = true := (Fast.chunk_eq 3 12 10).symm.trans (by decide +kernel)
private theorem w301At012Chunk11 : wChunk 3 12 11 = true := (Fast.chunk_eq 3 12 11).symm.trans (by decide +kernel)
private theorem w301At012Chunk12 : wChunk 3 12 12 = true := (Fast.chunk_eq 3 12 12).symm.trans (by decide +kernel)
private theorem w301At012Chunk13 : wChunk 3 12 13 = true := (Fast.chunk_eq 3 12 13).symm.trans (by decide +kernel)
private theorem w301At012Chunk14 : wChunk 3 12 14 = true := (Fast.chunk_eq 3 12 14).symm.trans (by decide +kernel)
private theorem w301At012Chunk15 : wChunk 3 12 15 = true := (Fast.chunk_eq 3 12 15).symm.trans (by decide +kernel)
private theorem w301At012Chunk16 : wChunk 3 12 16 = true := (Fast.chunk_eq 3 12 16).symm.trans (by decide +kernel)
private theorem w301At012 : (wTest 3) 12 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16].all (wChunk 3 12) = true
  simp only [List.all_cons,List.all_nil,w301At012Chunk00,w301At012Chunk01,w301At012Chunk02,w301At012Chunk03,w301At012Chunk04,w301At012Chunk05,w301At012Chunk06,w301At012Chunk07,w301At012Chunk08,w301At012Chunk09,w301At012Chunk10,w301At012Chunk11,w301At012Chunk12,w301At012Chunk13,w301At012Chunk14,w301At012Chunk15,w301At012Chunk16,Bool.and_self]
private theorem w301At013Chunk00 : wChunk 3 13 0 = true := (Fast.chunk_eq 3 13 0).symm.trans (by decide +kernel)
private theorem w301At013Chunk01 : wChunk 3 13 1 = true := (Fast.chunk_eq 3 13 1).symm.trans (by decide +kernel)
private theorem w301At013Chunk02 : wChunk 3 13 2 = true := (Fast.chunk_eq 3 13 2).symm.trans (by decide +kernel)
private theorem w301At013Chunk03 : wChunk 3 13 3 = true := (Fast.chunk_eq 3 13 3).symm.trans (by decide +kernel)
private theorem w301At013Chunk04 : wChunk 3 13 4 = true := (Fast.chunk_eq 3 13 4).symm.trans (by decide +kernel)
private theorem w301At013Chunk05 : wChunk 3 13 5 = true := (Fast.chunk_eq 3 13 5).symm.trans (by decide +kernel)
private theorem w301At013Chunk06 : wChunk 3 13 6 = true := (Fast.chunk_eq 3 13 6).symm.trans (by decide +kernel)
private theorem w301At013Chunk07 : wChunk 3 13 7 = true := (Fast.chunk_eq 3 13 7).symm.trans (by decide +kernel)
private theorem w301At013Chunk08 : wChunk 3 13 8 = true := (Fast.chunk_eq 3 13 8).symm.trans (by decide +kernel)
private theorem w301At013Chunk09 : wChunk 3 13 9 = true := (Fast.chunk_eq 3 13 9).symm.trans (by decide +kernel)
private theorem w301At013Chunk10 : wChunk 3 13 10 = true := (Fast.chunk_eq 3 13 10).symm.trans (by decide +kernel)
private theorem w301At013Chunk11 : wChunk 3 13 11 = true := (Fast.chunk_eq 3 13 11).symm.trans (by decide +kernel)
private theorem w301At013Chunk12 : wChunk 3 13 12 = true := (Fast.chunk_eq 3 13 12).symm.trans (by decide +kernel)
private theorem w301At013Chunk13 : wChunk 3 13 13 = true := (Fast.chunk_eq 3 13 13).symm.trans (by decide +kernel)
private theorem w301At013Chunk14 : wChunk 3 13 14 = true := (Fast.chunk_eq 3 13 14).symm.trans (by decide +kernel)
private theorem w301At013Chunk15 : wChunk 3 13 15 = true := (Fast.chunk_eq 3 13 15).symm.trans (by decide +kernel)
private theorem w301At013 : (wTest 3) 13 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 3 13) = true
  simp only [List.all_cons,List.all_nil,w301At013Chunk00,w301At013Chunk01,w301At013Chunk02,w301At013Chunk03,w301At013Chunk04,w301At013Chunk05,w301At013Chunk06,w301At013Chunk07,w301At013Chunk08,w301At013Chunk09,w301At013Chunk10,w301At013Chunk11,w301At013Chunk12,w301At013Chunk13,w301At013Chunk14,w301At013Chunk15,Bool.and_self]
private theorem w301At014Chunk00 : wChunk 3 14 0 = true := (Fast.chunk_eq 3 14 0).symm.trans (by decide +kernel)
private theorem w301At014Chunk01 : wChunk 3 14 1 = true := (Fast.chunk_eq 3 14 1).symm.trans (by decide +kernel)
private theorem w301At014Chunk02 : wChunk 3 14 2 = true := (Fast.chunk_eq 3 14 2).symm.trans (by decide +kernel)
private theorem w301At014Chunk03 : wChunk 3 14 3 = true := (Fast.chunk_eq 3 14 3).symm.trans (by decide +kernel)
private theorem w301At014Chunk04 : wChunk 3 14 4 = true := (Fast.chunk_eq 3 14 4).symm.trans (by decide +kernel)
private theorem w301At014Chunk05 : wChunk 3 14 5 = true := (Fast.chunk_eq 3 14 5).symm.trans (by decide +kernel)
private theorem w301At014Chunk06 : wChunk 3 14 6 = true := (Fast.chunk_eq 3 14 6).symm.trans (by decide +kernel)
private theorem w301At014Chunk07 : wChunk 3 14 7 = true := (Fast.chunk_eq 3 14 7).symm.trans (by decide +kernel)
private theorem w301At014Chunk08 : wChunk 3 14 8 = true := (Fast.chunk_eq 3 14 8).symm.trans (by decide +kernel)
private theorem w301At014Chunk09 : wChunk 3 14 9 = true := (Fast.chunk_eq 3 14 9).symm.trans (by decide +kernel)
private theorem w301At014Chunk10 : wChunk 3 14 10 = true := (Fast.chunk_eq 3 14 10).symm.trans (by decide +kernel)
private theorem w301At014Chunk11 : wChunk 3 14 11 = true := (Fast.chunk_eq 3 14 11).symm.trans (by decide +kernel)
private theorem w301At014Chunk12 : wChunk 3 14 12 = true := (Fast.chunk_eq 3 14 12).symm.trans (by decide +kernel)
private theorem w301At014Chunk13 : wChunk 3 14 13 = true := (Fast.chunk_eq 3 14 13).symm.trans (by decide +kernel)
private theorem w301At014Chunk14 : wChunk 3 14 14 = true := (Fast.chunk_eq 3 14 14).symm.trans (by decide +kernel)
private theorem w301At014Chunk15 : wChunk 3 14 15 = true := (Fast.chunk_eq 3 14 15).symm.trans (by decide +kernel)
private theorem w301At014 : (wTest 3) 14 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 3 14) = true
  simp only [List.all_cons,List.all_nil,w301At014Chunk00,w301At014Chunk01,w301At014Chunk02,w301At014Chunk03,w301At014Chunk04,w301At014Chunk05,w301At014Chunk06,w301At014Chunk07,w301At014Chunk08,w301At014Chunk09,w301At014Chunk10,w301At014Chunk11,w301At014Chunk12,w301At014Chunk13,w301At014Chunk14,w301At014Chunk15,Bool.and_self]
private theorem w301At015Chunk00 : wChunk 3 15 0 = true := (Fast.chunk_eq 3 15 0).symm.trans (by decide +kernel)
private theorem w301At015Chunk01 : wChunk 3 15 1 = true := (Fast.chunk_eq 3 15 1).symm.trans (by decide +kernel)
private theorem w301At015Chunk02 : wChunk 3 15 2 = true := (Fast.chunk_eq 3 15 2).symm.trans (by decide +kernel)
private theorem w301At015Chunk03 : wChunk 3 15 3 = true := (Fast.chunk_eq 3 15 3).symm.trans (by decide +kernel)
private theorem w301At015Chunk04 : wChunk 3 15 4 = true := (Fast.chunk_eq 3 15 4).symm.trans (by decide +kernel)
private theorem w301At015Chunk05 : wChunk 3 15 5 = true := (Fast.chunk_eq 3 15 5).symm.trans (by decide +kernel)
private theorem w301At015Chunk06 : wChunk 3 15 6 = true := (Fast.chunk_eq 3 15 6).symm.trans (by decide +kernel)
private theorem w301At015Chunk07 : wChunk 3 15 7 = true := (Fast.chunk_eq 3 15 7).symm.trans (by decide +kernel)
private theorem w301At015Chunk08 : wChunk 3 15 8 = true := (Fast.chunk_eq 3 15 8).symm.trans (by decide +kernel)
private theorem w301At015Chunk09 : wChunk 3 15 9 = true := (Fast.chunk_eq 3 15 9).symm.trans (by decide +kernel)
private theorem w301At015Chunk10 : wChunk 3 15 10 = true := (Fast.chunk_eq 3 15 10).symm.trans (by decide +kernel)
private theorem w301At015Chunk11 : wChunk 3 15 11 = true := (Fast.chunk_eq 3 15 11).symm.trans (by decide +kernel)
private theorem w301At015Chunk12 : wChunk 3 15 12 = true := (Fast.chunk_eq 3 15 12).symm.trans (by decide +kernel)
private theorem w301At015Chunk13 : wChunk 3 15 13 = true := (Fast.chunk_eq 3 15 13).symm.trans (by decide +kernel)
private theorem w301At015Chunk14 : wChunk 3 15 14 = true := (Fast.chunk_eq 3 15 14).symm.trans (by decide +kernel)
private theorem w301At015Chunk15 : wChunk 3 15 15 = true := (Fast.chunk_eq 3 15 15).symm.trans (by decide +kernel)
private theorem w301At015 : (wTest 3) 15 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 3 15) = true
  simp only [List.all_cons,List.all_nil,w301At015Chunk00,w301At015Chunk01,w301At015Chunk02,w301At015Chunk03,w301At015Chunk04,w301At015Chunk05,w301At015Chunk06,w301At015Chunk07,w301At015Chunk08,w301At015Chunk09,w301At015Chunk10,w301At015Chunk11,w301At015Chunk12,w301At015Chunk13,w301At015Chunk14,w301At015Chunk15,Bool.and_self]
private theorem w301At016Chunk00 : wChunk 3 16 0 = true := (Fast.chunk_eq 3 16 0).symm.trans (by decide +kernel)
private theorem w301At016Chunk01 : wChunk 3 16 1 = true := (Fast.chunk_eq 3 16 1).symm.trans (by decide +kernel)
private theorem w301At016Chunk02 : wChunk 3 16 2 = true := (Fast.chunk_eq 3 16 2).symm.trans (by decide +kernel)
private theorem w301At016Chunk03 : wChunk 3 16 3 = true := (Fast.chunk_eq 3 16 3).symm.trans (by decide +kernel)
private theorem w301At016Chunk04 : wChunk 3 16 4 = true := (Fast.chunk_eq 3 16 4).symm.trans (by decide +kernel)
private theorem w301At016Chunk05 : wChunk 3 16 5 = true := (Fast.chunk_eq 3 16 5).symm.trans (by decide +kernel)
private theorem w301At016Chunk06 : wChunk 3 16 6 = true := (Fast.chunk_eq 3 16 6).symm.trans (by decide +kernel)
private theorem w301At016Chunk07 : wChunk 3 16 7 = true := (Fast.chunk_eq 3 16 7).symm.trans (by decide +kernel)
private theorem w301At016Chunk08 : wChunk 3 16 8 = true := (Fast.chunk_eq 3 16 8).symm.trans (by decide +kernel)
private theorem w301At016Chunk09 : wChunk 3 16 9 = true := (Fast.chunk_eq 3 16 9).symm.trans (by decide +kernel)
private theorem w301At016Chunk10 : wChunk 3 16 10 = true := (Fast.chunk_eq 3 16 10).symm.trans (by decide +kernel)
private theorem w301At016Chunk11 : wChunk 3 16 11 = true := (Fast.chunk_eq 3 16 11).symm.trans (by decide +kernel)
private theorem w301At016Chunk12 : wChunk 3 16 12 = true := (Fast.chunk_eq 3 16 12).symm.trans (by decide +kernel)
private theorem w301At016Chunk13 : wChunk 3 16 13 = true := (Fast.chunk_eq 3 16 13).symm.trans (by decide +kernel)
private theorem w301At016Chunk14 : wChunk 3 16 14 = true := (Fast.chunk_eq 3 16 14).symm.trans (by decide +kernel)
private theorem w301At016Chunk15 : wChunk 3 16 15 = true := (Fast.chunk_eq 3 16 15).symm.trans (by decide +kernel)
private theorem w301At016 : (wTest 3) 16 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 3 16) = true
  simp only [List.all_cons,List.all_nil,w301At016Chunk00,w301At016Chunk01,w301At016Chunk02,w301At016Chunk03,w301At016Chunk04,w301At016Chunk05,w301At016Chunk06,w301At016Chunk07,w301At016Chunk08,w301At016Chunk09,w301At016Chunk10,w301At016Chunk11,w301At016Chunk12,w301At016Chunk13,w301At016Chunk14,w301At016Chunk15,Bool.and_self]
private theorem w301At017Chunk00 : wChunk 3 17 0 = true := (Fast.chunk_eq 3 17 0).symm.trans (by decide +kernel)
private theorem w301At017Chunk01 : wChunk 3 17 1 = true := (Fast.chunk_eq 3 17 1).symm.trans (by decide +kernel)
private theorem w301At017Chunk02 : wChunk 3 17 2 = true := (Fast.chunk_eq 3 17 2).symm.trans (by decide +kernel)
private theorem w301At017Chunk03 : wChunk 3 17 3 = true := (Fast.chunk_eq 3 17 3).symm.trans (by decide +kernel)
private theorem w301At017Chunk04 : wChunk 3 17 4 = true := (Fast.chunk_eq 3 17 4).symm.trans (by decide +kernel)
private theorem w301At017Chunk05 : wChunk 3 17 5 = true := (Fast.chunk_eq 3 17 5).symm.trans (by decide +kernel)
private theorem w301At017Chunk06 : wChunk 3 17 6 = true := (Fast.chunk_eq 3 17 6).symm.trans (by decide +kernel)
private theorem w301At017Chunk07 : wChunk 3 17 7 = true := (Fast.chunk_eq 3 17 7).symm.trans (by decide +kernel)
private theorem w301At017Chunk08 : wChunk 3 17 8 = true := (Fast.chunk_eq 3 17 8).symm.trans (by decide +kernel)
private theorem w301At017Chunk09 : wChunk 3 17 9 = true := (Fast.chunk_eq 3 17 9).symm.trans (by decide +kernel)
private theorem w301At017Chunk10 : wChunk 3 17 10 = true := (Fast.chunk_eq 3 17 10).symm.trans (by decide +kernel)
private theorem w301At017Chunk11 : wChunk 3 17 11 = true := (Fast.chunk_eq 3 17 11).symm.trans (by decide +kernel)
private theorem w301At017Chunk12 : wChunk 3 17 12 = true := (Fast.chunk_eq 3 17 12).symm.trans (by decide +kernel)
private theorem w301At017Chunk13 : wChunk 3 17 13 = true := (Fast.chunk_eq 3 17 13).symm.trans (by decide +kernel)
private theorem w301At017Chunk14 : wChunk 3 17 14 = true := (Fast.chunk_eq 3 17 14).symm.trans (by decide +kernel)
private theorem w301At017Chunk15 : wChunk 3 17 15 = true := (Fast.chunk_eq 3 17 15).symm.trans (by decide +kernel)
private theorem w301At017 : (wTest 3) 17 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 3 17) = true
  simp only [List.all_cons,List.all_nil,w301At017Chunk00,w301At017Chunk01,w301At017Chunk02,w301At017Chunk03,w301At017Chunk04,w301At017Chunk05,w301At017Chunk06,w301At017Chunk07,w301At017Chunk08,w301At017Chunk09,w301At017Chunk10,w301At017Chunk11,w301At017Chunk12,w301At017Chunk13,w301At017Chunk14,w301At017Chunk15,Bool.and_self]
theorem w301Pass : w301Ids.all (wTest 3) = true := by
  simp only [w301Ids,List.all_cons,List.all_nil,w301At009,w301At010,w301At011,w301At012,w301At013,w301At014,w301At015,w301At016,w301At017,Bool.and_self]

end Frankl.Certificate.Data
