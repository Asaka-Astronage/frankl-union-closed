module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w002Ids : List ℕ := [18,19,20,21,22,23,24,25,26]
private theorem w002At018Chunk00 : wChunk 0 18 0 = true := (Fast.chunk_eq 0 18 0).symm.trans (by decide +kernel)
private theorem w002At018Chunk01 : wChunk 0 18 1 = true := (Fast.chunk_eq 0 18 1).symm.trans (by decide +kernel)
private theorem w002At018Chunk02 : wChunk 0 18 2 = true := (Fast.chunk_eq 0 18 2).symm.trans (by decide +kernel)
private theorem w002At018Chunk03 : wChunk 0 18 3 = true := (Fast.chunk_eq 0 18 3).symm.trans (by decide +kernel)
private theorem w002At018Chunk04 : wChunk 0 18 4 = true := (Fast.chunk_eq 0 18 4).symm.trans (by decide +kernel)
private theorem w002At018Chunk05 : wChunk 0 18 5 = true := (Fast.chunk_eq 0 18 5).symm.trans (by decide +kernel)
private theorem w002At018Chunk06 : wChunk 0 18 6 = true := (Fast.chunk_eq 0 18 6).symm.trans (by decide +kernel)
private theorem w002At018Chunk07 : wChunk 0 18 7 = true := (Fast.chunk_eq 0 18 7).symm.trans (by decide +kernel)
private theorem w002At018Chunk08 : wChunk 0 18 8 = true := (Fast.chunk_eq 0 18 8).symm.trans (by decide +kernel)
private theorem w002At018Chunk09 : wChunk 0 18 9 = true := (Fast.chunk_eq 0 18 9).symm.trans (by decide +kernel)
private theorem w002At018Chunk10 : wChunk 0 18 10 = true := (Fast.chunk_eq 0 18 10).symm.trans (by decide +kernel)
private theorem w002At018Chunk11 : wChunk 0 18 11 = true := (Fast.chunk_eq 0 18 11).symm.trans (by decide +kernel)
private theorem w002At018Chunk12 : wChunk 0 18 12 = true := (Fast.chunk_eq 0 18 12).symm.trans (by decide +kernel)
private theorem w002At018Chunk13 : wChunk 0 18 13 = true := (Fast.chunk_eq 0 18 13).symm.trans (by decide +kernel)
private theorem w002At018Chunk14 : wChunk 0 18 14 = true := (Fast.chunk_eq 0 18 14).symm.trans (by decide +kernel)
private theorem w002At018Chunk15 : wChunk 0 18 15 = true := (Fast.chunk_eq 0 18 15).symm.trans (by decide +kernel)
private theorem w002At018 : (wTest 0) 18 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 0 18) = true
  simp only [List.all_cons,List.all_nil,w002At018Chunk00,w002At018Chunk01,w002At018Chunk02,w002At018Chunk03,w002At018Chunk04,w002At018Chunk05,w002At018Chunk06,w002At018Chunk07,w002At018Chunk08,w002At018Chunk09,w002At018Chunk10,w002At018Chunk11,w002At018Chunk12,w002At018Chunk13,w002At018Chunk14,w002At018Chunk15,Bool.and_self]
private theorem w002At019Chunk00 : wChunk 0 19 0 = true := (Fast.chunk_eq 0 19 0).symm.trans (by decide +kernel)
private theorem w002At019Chunk01 : wChunk 0 19 1 = true := (Fast.chunk_eq 0 19 1).symm.trans (by decide +kernel)
private theorem w002At019Chunk02 : wChunk 0 19 2 = true := (Fast.chunk_eq 0 19 2).symm.trans (by decide +kernel)
private theorem w002At019Chunk03 : wChunk 0 19 3 = true := (Fast.chunk_eq 0 19 3).symm.trans (by decide +kernel)
private theorem w002At019Chunk04 : wChunk 0 19 4 = true := (Fast.chunk_eq 0 19 4).symm.trans (by decide +kernel)
private theorem w002At019Chunk05 : wChunk 0 19 5 = true := (Fast.chunk_eq 0 19 5).symm.trans (by decide +kernel)
private theorem w002At019Chunk06 : wChunk 0 19 6 = true := (Fast.chunk_eq 0 19 6).symm.trans (by decide +kernel)
private theorem w002At019Chunk07 : wChunk 0 19 7 = true := (Fast.chunk_eq 0 19 7).symm.trans (by decide +kernel)
private theorem w002At019Chunk08 : wChunk 0 19 8 = true := (Fast.chunk_eq 0 19 8).symm.trans (by decide +kernel)
private theorem w002At019Chunk09 : wChunk 0 19 9 = true := (Fast.chunk_eq 0 19 9).symm.trans (by decide +kernel)
private theorem w002At019Chunk10 : wChunk 0 19 10 = true := (Fast.chunk_eq 0 19 10).symm.trans (by decide +kernel)
private theorem w002At019Chunk11 : wChunk 0 19 11 = true := (Fast.chunk_eq 0 19 11).symm.trans (by decide +kernel)
private theorem w002At019Chunk12 : wChunk 0 19 12 = true := (Fast.chunk_eq 0 19 12).symm.trans (by decide +kernel)
private theorem w002At019Chunk13 : wChunk 0 19 13 = true := (Fast.chunk_eq 0 19 13).symm.trans (by decide +kernel)
private theorem w002At019Chunk14 : wChunk 0 19 14 = true := (Fast.chunk_eq 0 19 14).symm.trans (by decide +kernel)
private theorem w002At019Chunk15 : wChunk 0 19 15 = true := (Fast.chunk_eq 0 19 15).symm.trans (by decide +kernel)
private theorem w002At019 : (wTest 0) 19 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 0 19) = true
  simp only [List.all_cons,List.all_nil,w002At019Chunk00,w002At019Chunk01,w002At019Chunk02,w002At019Chunk03,w002At019Chunk04,w002At019Chunk05,w002At019Chunk06,w002At019Chunk07,w002At019Chunk08,w002At019Chunk09,w002At019Chunk10,w002At019Chunk11,w002At019Chunk12,w002At019Chunk13,w002At019Chunk14,w002At019Chunk15,Bool.and_self]
private theorem w002At020Chunk00 : wChunk 0 20 0 = true := (Fast.chunk_eq 0 20 0).symm.trans (by decide +kernel)
private theorem w002At020Chunk01 : wChunk 0 20 1 = true := (Fast.chunk_eq 0 20 1).symm.trans (by decide +kernel)
private theorem w002At020Chunk02 : wChunk 0 20 2 = true := (Fast.chunk_eq 0 20 2).symm.trans (by decide +kernel)
private theorem w002At020Chunk03 : wChunk 0 20 3 = true := (Fast.chunk_eq 0 20 3).symm.trans (by decide +kernel)
private theorem w002At020Chunk04 : wChunk 0 20 4 = true := (Fast.chunk_eq 0 20 4).symm.trans (by decide +kernel)
private theorem w002At020Chunk05 : wChunk 0 20 5 = true := (Fast.chunk_eq 0 20 5).symm.trans (by decide +kernel)
private theorem w002At020Chunk06 : wChunk 0 20 6 = true := (Fast.chunk_eq 0 20 6).symm.trans (by decide +kernel)
private theorem w002At020Chunk07 : wChunk 0 20 7 = true := (Fast.chunk_eq 0 20 7).symm.trans (by decide +kernel)
private theorem w002At020Chunk08 : wChunk 0 20 8 = true := (Fast.chunk_eq 0 20 8).symm.trans (by decide +kernel)
private theorem w002At020Chunk09 : wChunk 0 20 9 = true := (Fast.chunk_eq 0 20 9).symm.trans (by decide +kernel)
private theorem w002At020Chunk10 : wChunk 0 20 10 = true := (Fast.chunk_eq 0 20 10).symm.trans (by decide +kernel)
private theorem w002At020Chunk11 : wChunk 0 20 11 = true := (Fast.chunk_eq 0 20 11).symm.trans (by decide +kernel)
private theorem w002At020Chunk12 : wChunk 0 20 12 = true := (Fast.chunk_eq 0 20 12).symm.trans (by decide +kernel)
private theorem w002At020Chunk13 : wChunk 0 20 13 = true := (Fast.chunk_eq 0 20 13).symm.trans (by decide +kernel)
private theorem w002At020Chunk14 : wChunk 0 20 14 = true := (Fast.chunk_eq 0 20 14).symm.trans (by decide +kernel)
private theorem w002At020Chunk15 : wChunk 0 20 15 = true := (Fast.chunk_eq 0 20 15).symm.trans (by decide +kernel)
private theorem w002At020 : (wTest 0) 20 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 0 20) = true
  simp only [List.all_cons,List.all_nil,w002At020Chunk00,w002At020Chunk01,w002At020Chunk02,w002At020Chunk03,w002At020Chunk04,w002At020Chunk05,w002At020Chunk06,w002At020Chunk07,w002At020Chunk08,w002At020Chunk09,w002At020Chunk10,w002At020Chunk11,w002At020Chunk12,w002At020Chunk13,w002At020Chunk14,w002At020Chunk15,Bool.and_self]
private theorem w002At021Chunk00 : wChunk 0 21 0 = true := (Fast.chunk_eq 0 21 0).symm.trans (by decide +kernel)
private theorem w002At021Chunk01 : wChunk 0 21 1 = true := (Fast.chunk_eq 0 21 1).symm.trans (by decide +kernel)
private theorem w002At021Chunk02 : wChunk 0 21 2 = true := (Fast.chunk_eq 0 21 2).symm.trans (by decide +kernel)
private theorem w002At021Chunk03 : wChunk 0 21 3 = true := (Fast.chunk_eq 0 21 3).symm.trans (by decide +kernel)
private theorem w002At021Chunk04 : wChunk 0 21 4 = true := (Fast.chunk_eq 0 21 4).symm.trans (by decide +kernel)
private theorem w002At021Chunk05 : wChunk 0 21 5 = true := (Fast.chunk_eq 0 21 5).symm.trans (by decide +kernel)
private theorem w002At021Chunk06 : wChunk 0 21 6 = true := (Fast.chunk_eq 0 21 6).symm.trans (by decide +kernel)
private theorem w002At021Chunk07 : wChunk 0 21 7 = true := (Fast.chunk_eq 0 21 7).symm.trans (by decide +kernel)
private theorem w002At021Chunk08 : wChunk 0 21 8 = true := (Fast.chunk_eq 0 21 8).symm.trans (by decide +kernel)
private theorem w002At021Chunk09 : wChunk 0 21 9 = true := (Fast.chunk_eq 0 21 9).symm.trans (by decide +kernel)
private theorem w002At021Chunk10 : wChunk 0 21 10 = true := (Fast.chunk_eq 0 21 10).symm.trans (by decide +kernel)
private theorem w002At021Chunk11 : wChunk 0 21 11 = true := (Fast.chunk_eq 0 21 11).symm.trans (by decide +kernel)
private theorem w002At021Chunk12 : wChunk 0 21 12 = true := (Fast.chunk_eq 0 21 12).symm.trans (by decide +kernel)
private theorem w002At021Chunk13 : wChunk 0 21 13 = true := (Fast.chunk_eq 0 21 13).symm.trans (by decide +kernel)
private theorem w002At021Chunk14 : wChunk 0 21 14 = true := (Fast.chunk_eq 0 21 14).symm.trans (by decide +kernel)
private theorem w002At021 : (wTest 0) 21 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 0 21) = true
  simp only [List.all_cons,List.all_nil,w002At021Chunk00,w002At021Chunk01,w002At021Chunk02,w002At021Chunk03,w002At021Chunk04,w002At021Chunk05,w002At021Chunk06,w002At021Chunk07,w002At021Chunk08,w002At021Chunk09,w002At021Chunk10,w002At021Chunk11,w002At021Chunk12,w002At021Chunk13,w002At021Chunk14,Bool.and_self]
private theorem w002At022Chunk00 : wChunk 0 22 0 = true := (Fast.chunk_eq 0 22 0).symm.trans (by decide +kernel)
private theorem w002At022Chunk01 : wChunk 0 22 1 = true := (Fast.chunk_eq 0 22 1).symm.trans (by decide +kernel)
private theorem w002At022Chunk02 : wChunk 0 22 2 = true := (Fast.chunk_eq 0 22 2).symm.trans (by decide +kernel)
private theorem w002At022Chunk03 : wChunk 0 22 3 = true := (Fast.chunk_eq 0 22 3).symm.trans (by decide +kernel)
private theorem w002At022Chunk04 : wChunk 0 22 4 = true := (Fast.chunk_eq 0 22 4).symm.trans (by decide +kernel)
private theorem w002At022Chunk05 : wChunk 0 22 5 = true := (Fast.chunk_eq 0 22 5).symm.trans (by decide +kernel)
private theorem w002At022Chunk06 : wChunk 0 22 6 = true := (Fast.chunk_eq 0 22 6).symm.trans (by decide +kernel)
private theorem w002At022Chunk07 : wChunk 0 22 7 = true := (Fast.chunk_eq 0 22 7).symm.trans (by decide +kernel)
private theorem w002At022Chunk08 : wChunk 0 22 8 = true := (Fast.chunk_eq 0 22 8).symm.trans (by decide +kernel)
private theorem w002At022Chunk09 : wChunk 0 22 9 = true := (Fast.chunk_eq 0 22 9).symm.trans (by decide +kernel)
private theorem w002At022Chunk10 : wChunk 0 22 10 = true := (Fast.chunk_eq 0 22 10).symm.trans (by decide +kernel)
private theorem w002At022Chunk11 : wChunk 0 22 11 = true := (Fast.chunk_eq 0 22 11).symm.trans (by decide +kernel)
private theorem w002At022Chunk12 : wChunk 0 22 12 = true := (Fast.chunk_eq 0 22 12).symm.trans (by decide +kernel)
private theorem w002At022Chunk13 : wChunk 0 22 13 = true := (Fast.chunk_eq 0 22 13).symm.trans (by decide +kernel)
private theorem w002At022Chunk14 : wChunk 0 22 14 = true := (Fast.chunk_eq 0 22 14).symm.trans (by decide +kernel)
private theorem w002At022 : (wTest 0) 22 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 0 22) = true
  simp only [List.all_cons,List.all_nil,w002At022Chunk00,w002At022Chunk01,w002At022Chunk02,w002At022Chunk03,w002At022Chunk04,w002At022Chunk05,w002At022Chunk06,w002At022Chunk07,w002At022Chunk08,w002At022Chunk09,w002At022Chunk10,w002At022Chunk11,w002At022Chunk12,w002At022Chunk13,w002At022Chunk14,Bool.and_self]
private theorem w002At023Chunk00 : wChunk 0 23 0 = true := (Fast.chunk_eq 0 23 0).symm.trans (by decide +kernel)
private theorem w002At023Chunk01 : wChunk 0 23 1 = true := (Fast.chunk_eq 0 23 1).symm.trans (by decide +kernel)
private theorem w002At023Chunk02 : wChunk 0 23 2 = true := (Fast.chunk_eq 0 23 2).symm.trans (by decide +kernel)
private theorem w002At023Chunk03 : wChunk 0 23 3 = true := (Fast.chunk_eq 0 23 3).symm.trans (by decide +kernel)
private theorem w002At023Chunk04 : wChunk 0 23 4 = true := (Fast.chunk_eq 0 23 4).symm.trans (by decide +kernel)
private theorem w002At023Chunk05 : wChunk 0 23 5 = true := (Fast.chunk_eq 0 23 5).symm.trans (by decide +kernel)
private theorem w002At023Chunk06 : wChunk 0 23 6 = true := (Fast.chunk_eq 0 23 6).symm.trans (by decide +kernel)
private theorem w002At023Chunk07 : wChunk 0 23 7 = true := (Fast.chunk_eq 0 23 7).symm.trans (by decide +kernel)
private theorem w002At023Chunk08 : wChunk 0 23 8 = true := (Fast.chunk_eq 0 23 8).symm.trans (by decide +kernel)
private theorem w002At023Chunk09 : wChunk 0 23 9 = true := (Fast.chunk_eq 0 23 9).symm.trans (by decide +kernel)
private theorem w002At023Chunk10 : wChunk 0 23 10 = true := (Fast.chunk_eq 0 23 10).symm.trans (by decide +kernel)
private theorem w002At023Chunk11 : wChunk 0 23 11 = true := (Fast.chunk_eq 0 23 11).symm.trans (by decide +kernel)
private theorem w002At023Chunk12 : wChunk 0 23 12 = true := (Fast.chunk_eq 0 23 12).symm.trans (by decide +kernel)
private theorem w002At023Chunk13 : wChunk 0 23 13 = true := (Fast.chunk_eq 0 23 13).symm.trans (by decide +kernel)
private theorem w002At023Chunk14 : wChunk 0 23 14 = true := (Fast.chunk_eq 0 23 14).symm.trans (by decide +kernel)
private theorem w002At023 : (wTest 0) 23 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 0 23) = true
  simp only [List.all_cons,List.all_nil,w002At023Chunk00,w002At023Chunk01,w002At023Chunk02,w002At023Chunk03,w002At023Chunk04,w002At023Chunk05,w002At023Chunk06,w002At023Chunk07,w002At023Chunk08,w002At023Chunk09,w002At023Chunk10,w002At023Chunk11,w002At023Chunk12,w002At023Chunk13,w002At023Chunk14,Bool.and_self]
private theorem w002At024Chunk00 : wChunk 0 24 0 = true := (Fast.chunk_eq 0 24 0).symm.trans (by decide +kernel)
private theorem w002At024Chunk01 : wChunk 0 24 1 = true := (Fast.chunk_eq 0 24 1).symm.trans (by decide +kernel)
private theorem w002At024Chunk02 : wChunk 0 24 2 = true := (Fast.chunk_eq 0 24 2).symm.trans (by decide +kernel)
private theorem w002At024Chunk03 : wChunk 0 24 3 = true := (Fast.chunk_eq 0 24 3).symm.trans (by decide +kernel)
private theorem w002At024Chunk04 : wChunk 0 24 4 = true := (Fast.chunk_eq 0 24 4).symm.trans (by decide +kernel)
private theorem w002At024Chunk05 : wChunk 0 24 5 = true := (Fast.chunk_eq 0 24 5).symm.trans (by decide +kernel)
private theorem w002At024Chunk06 : wChunk 0 24 6 = true := (Fast.chunk_eq 0 24 6).symm.trans (by decide +kernel)
private theorem w002At024Chunk07 : wChunk 0 24 7 = true := (Fast.chunk_eq 0 24 7).symm.trans (by decide +kernel)
private theorem w002At024Chunk08 : wChunk 0 24 8 = true := (Fast.chunk_eq 0 24 8).symm.trans (by decide +kernel)
private theorem w002At024Chunk09 : wChunk 0 24 9 = true := (Fast.chunk_eq 0 24 9).symm.trans (by decide +kernel)
private theorem w002At024Chunk10 : wChunk 0 24 10 = true := (Fast.chunk_eq 0 24 10).symm.trans (by decide +kernel)
private theorem w002At024Chunk11 : wChunk 0 24 11 = true := (Fast.chunk_eq 0 24 11).symm.trans (by decide +kernel)
private theorem w002At024Chunk12 : wChunk 0 24 12 = true := (Fast.chunk_eq 0 24 12).symm.trans (by decide +kernel)
private theorem w002At024Chunk13 : wChunk 0 24 13 = true := (Fast.chunk_eq 0 24 13).symm.trans (by decide +kernel)
private theorem w002At024Chunk14 : wChunk 0 24 14 = true := (Fast.chunk_eq 0 24 14).symm.trans (by decide +kernel)
private theorem w002At024 : (wTest 0) 24 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 0 24) = true
  simp only [List.all_cons,List.all_nil,w002At024Chunk00,w002At024Chunk01,w002At024Chunk02,w002At024Chunk03,w002At024Chunk04,w002At024Chunk05,w002At024Chunk06,w002At024Chunk07,w002At024Chunk08,w002At024Chunk09,w002At024Chunk10,w002At024Chunk11,w002At024Chunk12,w002At024Chunk13,w002At024Chunk14,Bool.and_self]
private theorem w002At025Chunk00 : wChunk 0 25 0 = true := (Fast.chunk_eq 0 25 0).symm.trans (by decide +kernel)
private theorem w002At025Chunk01 : wChunk 0 25 1 = true := (Fast.chunk_eq 0 25 1).symm.trans (by decide +kernel)
private theorem w002At025Chunk02 : wChunk 0 25 2 = true := (Fast.chunk_eq 0 25 2).symm.trans (by decide +kernel)
private theorem w002At025Chunk03 : wChunk 0 25 3 = true := (Fast.chunk_eq 0 25 3).symm.trans (by decide +kernel)
private theorem w002At025Chunk04 : wChunk 0 25 4 = true := (Fast.chunk_eq 0 25 4).symm.trans (by decide +kernel)
private theorem w002At025Chunk05 : wChunk 0 25 5 = true := (Fast.chunk_eq 0 25 5).symm.trans (by decide +kernel)
private theorem w002At025Chunk06 : wChunk 0 25 6 = true := (Fast.chunk_eq 0 25 6).symm.trans (by decide +kernel)
private theorem w002At025Chunk07 : wChunk 0 25 7 = true := (Fast.chunk_eq 0 25 7).symm.trans (by decide +kernel)
private theorem w002At025Chunk08 : wChunk 0 25 8 = true := (Fast.chunk_eq 0 25 8).symm.trans (by decide +kernel)
private theorem w002At025Chunk09 : wChunk 0 25 9 = true := (Fast.chunk_eq 0 25 9).symm.trans (by decide +kernel)
private theorem w002At025Chunk10 : wChunk 0 25 10 = true := (Fast.chunk_eq 0 25 10).symm.trans (by decide +kernel)
private theorem w002At025Chunk11 : wChunk 0 25 11 = true := (Fast.chunk_eq 0 25 11).symm.trans (by decide +kernel)
private theorem w002At025Chunk12 : wChunk 0 25 12 = true := (Fast.chunk_eq 0 25 12).symm.trans (by decide +kernel)
private theorem w002At025Chunk13 : wChunk 0 25 13 = true := (Fast.chunk_eq 0 25 13).symm.trans (by decide +kernel)
private theorem w002At025Chunk14 : wChunk 0 25 14 = true := (Fast.chunk_eq 0 25 14).symm.trans (by decide +kernel)
private theorem w002At025 : (wTest 0) 25 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 0 25) = true
  simp only [List.all_cons,List.all_nil,w002At025Chunk00,w002At025Chunk01,w002At025Chunk02,w002At025Chunk03,w002At025Chunk04,w002At025Chunk05,w002At025Chunk06,w002At025Chunk07,w002At025Chunk08,w002At025Chunk09,w002At025Chunk10,w002At025Chunk11,w002At025Chunk12,w002At025Chunk13,w002At025Chunk14,Bool.and_self]
private theorem w002At026Chunk00 : wChunk 0 26 0 = true := (Fast.chunk_eq 0 26 0).symm.trans (by decide +kernel)
private theorem w002At026Chunk01 : wChunk 0 26 1 = true := (Fast.chunk_eq 0 26 1).symm.trans (by decide +kernel)
private theorem w002At026Chunk02 : wChunk 0 26 2 = true := (Fast.chunk_eq 0 26 2).symm.trans (by decide +kernel)
private theorem w002At026Chunk03 : wChunk 0 26 3 = true := (Fast.chunk_eq 0 26 3).symm.trans (by decide +kernel)
private theorem w002At026Chunk04 : wChunk 0 26 4 = true := (Fast.chunk_eq 0 26 4).symm.trans (by decide +kernel)
private theorem w002At026Chunk05 : wChunk 0 26 5 = true := (Fast.chunk_eq 0 26 5).symm.trans (by decide +kernel)
private theorem w002At026Chunk06 : wChunk 0 26 6 = true := (Fast.chunk_eq 0 26 6).symm.trans (by decide +kernel)
private theorem w002At026Chunk07 : wChunk 0 26 7 = true := (Fast.chunk_eq 0 26 7).symm.trans (by decide +kernel)
private theorem w002At026Chunk08 : wChunk 0 26 8 = true := (Fast.chunk_eq 0 26 8).symm.trans (by decide +kernel)
private theorem w002At026Chunk09 : wChunk 0 26 9 = true := (Fast.chunk_eq 0 26 9).symm.trans (by decide +kernel)
private theorem w002At026Chunk10 : wChunk 0 26 10 = true := (Fast.chunk_eq 0 26 10).symm.trans (by decide +kernel)
private theorem w002At026Chunk11 : wChunk 0 26 11 = true := (Fast.chunk_eq 0 26 11).symm.trans (by decide +kernel)
private theorem w002At026Chunk12 : wChunk 0 26 12 = true := (Fast.chunk_eq 0 26 12).symm.trans (by decide +kernel)
private theorem w002At026Chunk13 : wChunk 0 26 13 = true := (Fast.chunk_eq 0 26 13).symm.trans (by decide +kernel)
private theorem w002At026Chunk14 : wChunk 0 26 14 = true := (Fast.chunk_eq 0 26 14).symm.trans (by decide +kernel)
private theorem w002At026 : (wTest 0) 26 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 0 26) = true
  simp only [List.all_cons,List.all_nil,w002At026Chunk00,w002At026Chunk01,w002At026Chunk02,w002At026Chunk03,w002At026Chunk04,w002At026Chunk05,w002At026Chunk06,w002At026Chunk07,w002At026Chunk08,w002At026Chunk09,w002At026Chunk10,w002At026Chunk11,w002At026Chunk12,w002At026Chunk13,w002At026Chunk14,Bool.and_self]
theorem w002Pass : w002Ids.all (wTest 0) = true := by
  simp only [w002Ids,List.all_cons,List.all_nil,w002At018,w002At019,w002At020,w002At021,w002At022,w002At023,w002At024,w002At025,w002At026,Bool.and_self]

end Frankl.Certificate.Data
