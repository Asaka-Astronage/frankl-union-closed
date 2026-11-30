module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w302Ids : List ℕ := [18,19,20,21,22,23,24,25,26]
private theorem w302At018Chunk00 : wChunk 3 18 0 = true := (Fast.chunk_eq 3 18 0).symm.trans (by decide +kernel)
private theorem w302At018Chunk01 : wChunk 3 18 1 = true := (Fast.chunk_eq 3 18 1).symm.trans (by decide +kernel)
private theorem w302At018Chunk02 : wChunk 3 18 2 = true := (Fast.chunk_eq 3 18 2).symm.trans (by decide +kernel)
private theorem w302At018Chunk03 : wChunk 3 18 3 = true := (Fast.chunk_eq 3 18 3).symm.trans (by decide +kernel)
private theorem w302At018Chunk04 : wChunk 3 18 4 = true := (Fast.chunk_eq 3 18 4).symm.trans (by decide +kernel)
private theorem w302At018Chunk05 : wChunk 3 18 5 = true := (Fast.chunk_eq 3 18 5).symm.trans (by decide +kernel)
private theorem w302At018Chunk06 : wChunk 3 18 6 = true := (Fast.chunk_eq 3 18 6).symm.trans (by decide +kernel)
private theorem w302At018Chunk07 : wChunk 3 18 7 = true := (Fast.chunk_eq 3 18 7).symm.trans (by decide +kernel)
private theorem w302At018Chunk08 : wChunk 3 18 8 = true := (Fast.chunk_eq 3 18 8).symm.trans (by decide +kernel)
private theorem w302At018Chunk09 : wChunk 3 18 9 = true := (Fast.chunk_eq 3 18 9).symm.trans (by decide +kernel)
private theorem w302At018Chunk10 : wChunk 3 18 10 = true := (Fast.chunk_eq 3 18 10).symm.trans (by decide +kernel)
private theorem w302At018Chunk11 : wChunk 3 18 11 = true := (Fast.chunk_eq 3 18 11).symm.trans (by decide +kernel)
private theorem w302At018Chunk12 : wChunk 3 18 12 = true := (Fast.chunk_eq 3 18 12).symm.trans (by decide +kernel)
private theorem w302At018Chunk13 : wChunk 3 18 13 = true := (Fast.chunk_eq 3 18 13).symm.trans (by decide +kernel)
private theorem w302At018Chunk14 : wChunk 3 18 14 = true := (Fast.chunk_eq 3 18 14).symm.trans (by decide +kernel)
private theorem w302At018Chunk15 : wChunk 3 18 15 = true := (Fast.chunk_eq 3 18 15).symm.trans (by decide +kernel)
private theorem w302At018 : (wTest 3) 18 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 3 18) = true
  simp only [List.all_cons,List.all_nil,w302At018Chunk00,w302At018Chunk01,w302At018Chunk02,w302At018Chunk03,w302At018Chunk04,w302At018Chunk05,w302At018Chunk06,w302At018Chunk07,w302At018Chunk08,w302At018Chunk09,w302At018Chunk10,w302At018Chunk11,w302At018Chunk12,w302At018Chunk13,w302At018Chunk14,w302At018Chunk15,Bool.and_self]
private theorem w302At019Chunk00 : wChunk 3 19 0 = true := (Fast.chunk_eq 3 19 0).symm.trans (by decide +kernel)
private theorem w302At019Chunk01 : wChunk 3 19 1 = true := (Fast.chunk_eq 3 19 1).symm.trans (by decide +kernel)
private theorem w302At019Chunk02 : wChunk 3 19 2 = true := (Fast.chunk_eq 3 19 2).symm.trans (by decide +kernel)
private theorem w302At019Chunk03 : wChunk 3 19 3 = true := (Fast.chunk_eq 3 19 3).symm.trans (by decide +kernel)
private theorem w302At019Chunk04 : wChunk 3 19 4 = true := (Fast.chunk_eq 3 19 4).symm.trans (by decide +kernel)
private theorem w302At019Chunk05 : wChunk 3 19 5 = true := (Fast.chunk_eq 3 19 5).symm.trans (by decide +kernel)
private theorem w302At019Chunk06 : wChunk 3 19 6 = true := (Fast.chunk_eq 3 19 6).symm.trans (by decide +kernel)
private theorem w302At019Chunk07 : wChunk 3 19 7 = true := (Fast.chunk_eq 3 19 7).symm.trans (by decide +kernel)
private theorem w302At019Chunk08 : wChunk 3 19 8 = true := (Fast.chunk_eq 3 19 8).symm.trans (by decide +kernel)
private theorem w302At019Chunk09 : wChunk 3 19 9 = true := (Fast.chunk_eq 3 19 9).symm.trans (by decide +kernel)
private theorem w302At019Chunk10 : wChunk 3 19 10 = true := (Fast.chunk_eq 3 19 10).symm.trans (by decide +kernel)
private theorem w302At019Chunk11 : wChunk 3 19 11 = true := (Fast.chunk_eq 3 19 11).symm.trans (by decide +kernel)
private theorem w302At019Chunk12 : wChunk 3 19 12 = true := (Fast.chunk_eq 3 19 12).symm.trans (by decide +kernel)
private theorem w302At019Chunk13 : wChunk 3 19 13 = true := (Fast.chunk_eq 3 19 13).symm.trans (by decide +kernel)
private theorem w302At019Chunk14 : wChunk 3 19 14 = true := (Fast.chunk_eq 3 19 14).symm.trans (by decide +kernel)
private theorem w302At019Chunk15 : wChunk 3 19 15 = true := (Fast.chunk_eq 3 19 15).symm.trans (by decide +kernel)
private theorem w302At019 : (wTest 3) 19 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 3 19) = true
  simp only [List.all_cons,List.all_nil,w302At019Chunk00,w302At019Chunk01,w302At019Chunk02,w302At019Chunk03,w302At019Chunk04,w302At019Chunk05,w302At019Chunk06,w302At019Chunk07,w302At019Chunk08,w302At019Chunk09,w302At019Chunk10,w302At019Chunk11,w302At019Chunk12,w302At019Chunk13,w302At019Chunk14,w302At019Chunk15,Bool.and_self]
private theorem w302At020Chunk00 : wChunk 3 20 0 = true := (Fast.chunk_eq 3 20 0).symm.trans (by decide +kernel)
private theorem w302At020Chunk01 : wChunk 3 20 1 = true := (Fast.chunk_eq 3 20 1).symm.trans (by decide +kernel)
private theorem w302At020Chunk02 : wChunk 3 20 2 = true := (Fast.chunk_eq 3 20 2).symm.trans (by decide +kernel)
private theorem w302At020Chunk03 : wChunk 3 20 3 = true := (Fast.chunk_eq 3 20 3).symm.trans (by decide +kernel)
private theorem w302At020Chunk04 : wChunk 3 20 4 = true := (Fast.chunk_eq 3 20 4).symm.trans (by decide +kernel)
private theorem w302At020Chunk05 : wChunk 3 20 5 = true := (Fast.chunk_eq 3 20 5).symm.trans (by decide +kernel)
private theorem w302At020Chunk06 : wChunk 3 20 6 = true := (Fast.chunk_eq 3 20 6).symm.trans (by decide +kernel)
private theorem w302At020Chunk07 : wChunk 3 20 7 = true := (Fast.chunk_eq 3 20 7).symm.trans (by decide +kernel)
private theorem w302At020Chunk08 : wChunk 3 20 8 = true := (Fast.chunk_eq 3 20 8).symm.trans (by decide +kernel)
private theorem w302At020Chunk09 : wChunk 3 20 9 = true := (Fast.chunk_eq 3 20 9).symm.trans (by decide +kernel)
private theorem w302At020Chunk10 : wChunk 3 20 10 = true := (Fast.chunk_eq 3 20 10).symm.trans (by decide +kernel)
private theorem w302At020Chunk11 : wChunk 3 20 11 = true := (Fast.chunk_eq 3 20 11).symm.trans (by decide +kernel)
private theorem w302At020Chunk12 : wChunk 3 20 12 = true := (Fast.chunk_eq 3 20 12).symm.trans (by decide +kernel)
private theorem w302At020Chunk13 : wChunk 3 20 13 = true := (Fast.chunk_eq 3 20 13).symm.trans (by decide +kernel)
private theorem w302At020Chunk14 : wChunk 3 20 14 = true := (Fast.chunk_eq 3 20 14).symm.trans (by decide +kernel)
private theorem w302At020Chunk15 : wChunk 3 20 15 = true := (Fast.chunk_eq 3 20 15).symm.trans (by decide +kernel)
private theorem w302At020 : (wTest 3) 20 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 3 20) = true
  simp only [List.all_cons,List.all_nil,w302At020Chunk00,w302At020Chunk01,w302At020Chunk02,w302At020Chunk03,w302At020Chunk04,w302At020Chunk05,w302At020Chunk06,w302At020Chunk07,w302At020Chunk08,w302At020Chunk09,w302At020Chunk10,w302At020Chunk11,w302At020Chunk12,w302At020Chunk13,w302At020Chunk14,w302At020Chunk15,Bool.and_self]
private theorem w302At021Chunk00 : wChunk 3 21 0 = true := (Fast.chunk_eq 3 21 0).symm.trans (by decide +kernel)
private theorem w302At021Chunk01 : wChunk 3 21 1 = true := (Fast.chunk_eq 3 21 1).symm.trans (by decide +kernel)
private theorem w302At021Chunk02 : wChunk 3 21 2 = true := (Fast.chunk_eq 3 21 2).symm.trans (by decide +kernel)
private theorem w302At021Chunk03 : wChunk 3 21 3 = true := (Fast.chunk_eq 3 21 3).symm.trans (by decide +kernel)
private theorem w302At021Chunk04 : wChunk 3 21 4 = true := (Fast.chunk_eq 3 21 4).symm.trans (by decide +kernel)
private theorem w302At021Chunk05 : wChunk 3 21 5 = true := (Fast.chunk_eq 3 21 5).symm.trans (by decide +kernel)
private theorem w302At021Chunk06 : wChunk 3 21 6 = true := (Fast.chunk_eq 3 21 6).symm.trans (by decide +kernel)
private theorem w302At021Chunk07 : wChunk 3 21 7 = true := (Fast.chunk_eq 3 21 7).symm.trans (by decide +kernel)
private theorem w302At021Chunk08 : wChunk 3 21 8 = true := (Fast.chunk_eq 3 21 8).symm.trans (by decide +kernel)
private theorem w302At021Chunk09 : wChunk 3 21 9 = true := (Fast.chunk_eq 3 21 9).symm.trans (by decide +kernel)
private theorem w302At021Chunk10 : wChunk 3 21 10 = true := (Fast.chunk_eq 3 21 10).symm.trans (by decide +kernel)
private theorem w302At021Chunk11 : wChunk 3 21 11 = true := (Fast.chunk_eq 3 21 11).symm.trans (by decide +kernel)
private theorem w302At021Chunk12 : wChunk 3 21 12 = true := (Fast.chunk_eq 3 21 12).symm.trans (by decide +kernel)
private theorem w302At021Chunk13 : wChunk 3 21 13 = true := (Fast.chunk_eq 3 21 13).symm.trans (by decide +kernel)
private theorem w302At021Chunk14 : wChunk 3 21 14 = true := (Fast.chunk_eq 3 21 14).symm.trans (by decide +kernel)
private theorem w302At021 : (wTest 3) 21 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 3 21) = true
  simp only [List.all_cons,List.all_nil,w302At021Chunk00,w302At021Chunk01,w302At021Chunk02,w302At021Chunk03,w302At021Chunk04,w302At021Chunk05,w302At021Chunk06,w302At021Chunk07,w302At021Chunk08,w302At021Chunk09,w302At021Chunk10,w302At021Chunk11,w302At021Chunk12,w302At021Chunk13,w302At021Chunk14,Bool.and_self]
private theorem w302At022Chunk00 : wChunk 3 22 0 = true := (Fast.chunk_eq 3 22 0).symm.trans (by decide +kernel)
private theorem w302At022Chunk01 : wChunk 3 22 1 = true := (Fast.chunk_eq 3 22 1).symm.trans (by decide +kernel)
private theorem w302At022Chunk02 : wChunk 3 22 2 = true := (Fast.chunk_eq 3 22 2).symm.trans (by decide +kernel)
private theorem w302At022Chunk03 : wChunk 3 22 3 = true := (Fast.chunk_eq 3 22 3).symm.trans (by decide +kernel)
private theorem w302At022Chunk04 : wChunk 3 22 4 = true := (Fast.chunk_eq 3 22 4).symm.trans (by decide +kernel)
private theorem w302At022Chunk05 : wChunk 3 22 5 = true := (Fast.chunk_eq 3 22 5).symm.trans (by decide +kernel)
private theorem w302At022Chunk06 : wChunk 3 22 6 = true := (Fast.chunk_eq 3 22 6).symm.trans (by decide +kernel)
private theorem w302At022Chunk07 : wChunk 3 22 7 = true := (Fast.chunk_eq 3 22 7).symm.trans (by decide +kernel)
private theorem w302At022Chunk08 : wChunk 3 22 8 = true := (Fast.chunk_eq 3 22 8).symm.trans (by decide +kernel)
private theorem w302At022Chunk09 : wChunk 3 22 9 = true := (Fast.chunk_eq 3 22 9).symm.trans (by decide +kernel)
private theorem w302At022Chunk10 : wChunk 3 22 10 = true := (Fast.chunk_eq 3 22 10).symm.trans (by decide +kernel)
private theorem w302At022Chunk11 : wChunk 3 22 11 = true := (Fast.chunk_eq 3 22 11).symm.trans (by decide +kernel)
private theorem w302At022Chunk12 : wChunk 3 22 12 = true := (Fast.chunk_eq 3 22 12).symm.trans (by decide +kernel)
private theorem w302At022Chunk13 : wChunk 3 22 13 = true := (Fast.chunk_eq 3 22 13).symm.trans (by decide +kernel)
private theorem w302At022Chunk14 : wChunk 3 22 14 = true := (Fast.chunk_eq 3 22 14).symm.trans (by decide +kernel)
private theorem w302At022 : (wTest 3) 22 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 3 22) = true
  simp only [List.all_cons,List.all_nil,w302At022Chunk00,w302At022Chunk01,w302At022Chunk02,w302At022Chunk03,w302At022Chunk04,w302At022Chunk05,w302At022Chunk06,w302At022Chunk07,w302At022Chunk08,w302At022Chunk09,w302At022Chunk10,w302At022Chunk11,w302At022Chunk12,w302At022Chunk13,w302At022Chunk14,Bool.and_self]
private theorem w302At023Chunk00 : wChunk 3 23 0 = true := (Fast.chunk_eq 3 23 0).symm.trans (by decide +kernel)
private theorem w302At023Chunk01 : wChunk 3 23 1 = true := (Fast.chunk_eq 3 23 1).symm.trans (by decide +kernel)
private theorem w302At023Chunk02 : wChunk 3 23 2 = true := (Fast.chunk_eq 3 23 2).symm.trans (by decide +kernel)
private theorem w302At023Chunk03 : wChunk 3 23 3 = true := (Fast.chunk_eq 3 23 3).symm.trans (by decide +kernel)
private theorem w302At023Chunk04 : wChunk 3 23 4 = true := (Fast.chunk_eq 3 23 4).symm.trans (by decide +kernel)
private theorem w302At023Chunk05 : wChunk 3 23 5 = true := (Fast.chunk_eq 3 23 5).symm.trans (by decide +kernel)
private theorem w302At023Chunk06 : wChunk 3 23 6 = true := (Fast.chunk_eq 3 23 6).symm.trans (by decide +kernel)
private theorem w302At023Chunk07 : wChunk 3 23 7 = true := (Fast.chunk_eq 3 23 7).symm.trans (by decide +kernel)
private theorem w302At023Chunk08 : wChunk 3 23 8 = true := (Fast.chunk_eq 3 23 8).symm.trans (by decide +kernel)
private theorem w302At023Chunk09 : wChunk 3 23 9 = true := (Fast.chunk_eq 3 23 9).symm.trans (by decide +kernel)
private theorem w302At023Chunk10 : wChunk 3 23 10 = true := (Fast.chunk_eq 3 23 10).symm.trans (by decide +kernel)
private theorem w302At023Chunk11 : wChunk 3 23 11 = true := (Fast.chunk_eq 3 23 11).symm.trans (by decide +kernel)
private theorem w302At023Chunk12 : wChunk 3 23 12 = true := (Fast.chunk_eq 3 23 12).symm.trans (by decide +kernel)
private theorem w302At023Chunk13 : wChunk 3 23 13 = true := (Fast.chunk_eq 3 23 13).symm.trans (by decide +kernel)
private theorem w302At023Chunk14 : wChunk 3 23 14 = true := (Fast.chunk_eq 3 23 14).symm.trans (by decide +kernel)
private theorem w302At023 : (wTest 3) 23 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 3 23) = true
  simp only [List.all_cons,List.all_nil,w302At023Chunk00,w302At023Chunk01,w302At023Chunk02,w302At023Chunk03,w302At023Chunk04,w302At023Chunk05,w302At023Chunk06,w302At023Chunk07,w302At023Chunk08,w302At023Chunk09,w302At023Chunk10,w302At023Chunk11,w302At023Chunk12,w302At023Chunk13,w302At023Chunk14,Bool.and_self]
private theorem w302At024Chunk00 : wChunk 3 24 0 = true := (Fast.chunk_eq 3 24 0).symm.trans (by decide +kernel)
private theorem w302At024Chunk01 : wChunk 3 24 1 = true := (Fast.chunk_eq 3 24 1).symm.trans (by decide +kernel)
private theorem w302At024Chunk02 : wChunk 3 24 2 = true := (Fast.chunk_eq 3 24 2).symm.trans (by decide +kernel)
private theorem w302At024Chunk03 : wChunk 3 24 3 = true := (Fast.chunk_eq 3 24 3).symm.trans (by decide +kernel)
private theorem w302At024Chunk04 : wChunk 3 24 4 = true := (Fast.chunk_eq 3 24 4).symm.trans (by decide +kernel)
private theorem w302At024Chunk05 : wChunk 3 24 5 = true := (Fast.chunk_eq 3 24 5).symm.trans (by decide +kernel)
private theorem w302At024Chunk06 : wChunk 3 24 6 = true := (Fast.chunk_eq 3 24 6).symm.trans (by decide +kernel)
private theorem w302At024Chunk07 : wChunk 3 24 7 = true := (Fast.chunk_eq 3 24 7).symm.trans (by decide +kernel)
private theorem w302At024Chunk08 : wChunk 3 24 8 = true := (Fast.chunk_eq 3 24 8).symm.trans (by decide +kernel)
private theorem w302At024Chunk09 : wChunk 3 24 9 = true := (Fast.chunk_eq 3 24 9).symm.trans (by decide +kernel)
private theorem w302At024Chunk10 : wChunk 3 24 10 = true := (Fast.chunk_eq 3 24 10).symm.trans (by decide +kernel)
private theorem w302At024Chunk11 : wChunk 3 24 11 = true := (Fast.chunk_eq 3 24 11).symm.trans (by decide +kernel)
private theorem w302At024Chunk12 : wChunk 3 24 12 = true := (Fast.chunk_eq 3 24 12).symm.trans (by decide +kernel)
private theorem w302At024Chunk13 : wChunk 3 24 13 = true := (Fast.chunk_eq 3 24 13).symm.trans (by decide +kernel)
private theorem w302At024Chunk14 : wChunk 3 24 14 = true := (Fast.chunk_eq 3 24 14).symm.trans (by decide +kernel)
private theorem w302At024 : (wTest 3) 24 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 3 24) = true
  simp only [List.all_cons,List.all_nil,w302At024Chunk00,w302At024Chunk01,w302At024Chunk02,w302At024Chunk03,w302At024Chunk04,w302At024Chunk05,w302At024Chunk06,w302At024Chunk07,w302At024Chunk08,w302At024Chunk09,w302At024Chunk10,w302At024Chunk11,w302At024Chunk12,w302At024Chunk13,w302At024Chunk14,Bool.and_self]
private theorem w302At025Chunk00 : wChunk 3 25 0 = true := (Fast.chunk_eq 3 25 0).symm.trans (by decide +kernel)
private theorem w302At025Chunk01 : wChunk 3 25 1 = true := (Fast.chunk_eq 3 25 1).symm.trans (by decide +kernel)
private theorem w302At025Chunk02 : wChunk 3 25 2 = true := (Fast.chunk_eq 3 25 2).symm.trans (by decide +kernel)
private theorem w302At025Chunk03 : wChunk 3 25 3 = true := (Fast.chunk_eq 3 25 3).symm.trans (by decide +kernel)
private theorem w302At025Chunk04 : wChunk 3 25 4 = true := (Fast.chunk_eq 3 25 4).symm.trans (by decide +kernel)
private theorem w302At025Chunk05 : wChunk 3 25 5 = true := (Fast.chunk_eq 3 25 5).symm.trans (by decide +kernel)
private theorem w302At025Chunk06 : wChunk 3 25 6 = true := (Fast.chunk_eq 3 25 6).symm.trans (by decide +kernel)
private theorem w302At025Chunk07 : wChunk 3 25 7 = true := (Fast.chunk_eq 3 25 7).symm.trans (by decide +kernel)
private theorem w302At025Chunk08 : wChunk 3 25 8 = true := (Fast.chunk_eq 3 25 8).symm.trans (by decide +kernel)
private theorem w302At025Chunk09 : wChunk 3 25 9 = true := (Fast.chunk_eq 3 25 9).symm.trans (by decide +kernel)
private theorem w302At025Chunk10 : wChunk 3 25 10 = true := (Fast.chunk_eq 3 25 10).symm.trans (by decide +kernel)
private theorem w302At025Chunk11 : wChunk 3 25 11 = true := (Fast.chunk_eq 3 25 11).symm.trans (by decide +kernel)
private theorem w302At025Chunk12 : wChunk 3 25 12 = true := (Fast.chunk_eq 3 25 12).symm.trans (by decide +kernel)
private theorem w302At025Chunk13 : wChunk 3 25 13 = true := (Fast.chunk_eq 3 25 13).symm.trans (by decide +kernel)
private theorem w302At025Chunk14 : wChunk 3 25 14 = true := (Fast.chunk_eq 3 25 14).symm.trans (by decide +kernel)
private theorem w302At025 : (wTest 3) 25 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 3 25) = true
  simp only [List.all_cons,List.all_nil,w302At025Chunk00,w302At025Chunk01,w302At025Chunk02,w302At025Chunk03,w302At025Chunk04,w302At025Chunk05,w302At025Chunk06,w302At025Chunk07,w302At025Chunk08,w302At025Chunk09,w302At025Chunk10,w302At025Chunk11,w302At025Chunk12,w302At025Chunk13,w302At025Chunk14,Bool.and_self]
private theorem w302At026Chunk00 : wChunk 3 26 0 = true := (Fast.chunk_eq 3 26 0).symm.trans (by decide +kernel)
private theorem w302At026Chunk01 : wChunk 3 26 1 = true := (Fast.chunk_eq 3 26 1).symm.trans (by decide +kernel)
private theorem w302At026Chunk02 : wChunk 3 26 2 = true := (Fast.chunk_eq 3 26 2).symm.trans (by decide +kernel)
private theorem w302At026Chunk03 : wChunk 3 26 3 = true := (Fast.chunk_eq 3 26 3).symm.trans (by decide +kernel)
private theorem w302At026Chunk04 : wChunk 3 26 4 = true := (Fast.chunk_eq 3 26 4).symm.trans (by decide +kernel)
private theorem w302At026Chunk05 : wChunk 3 26 5 = true := (Fast.chunk_eq 3 26 5).symm.trans (by decide +kernel)
private theorem w302At026Chunk06 : wChunk 3 26 6 = true := (Fast.chunk_eq 3 26 6).symm.trans (by decide +kernel)
private theorem w302At026Chunk07 : wChunk 3 26 7 = true := (Fast.chunk_eq 3 26 7).symm.trans (by decide +kernel)
private theorem w302At026Chunk08 : wChunk 3 26 8 = true := (Fast.chunk_eq 3 26 8).symm.trans (by decide +kernel)
private theorem w302At026Chunk09 : wChunk 3 26 9 = true := (Fast.chunk_eq 3 26 9).symm.trans (by decide +kernel)
private theorem w302At026Chunk10 : wChunk 3 26 10 = true := (Fast.chunk_eq 3 26 10).symm.trans (by decide +kernel)
private theorem w302At026Chunk11 : wChunk 3 26 11 = true := (Fast.chunk_eq 3 26 11).symm.trans (by decide +kernel)
private theorem w302At026Chunk12 : wChunk 3 26 12 = true := (Fast.chunk_eq 3 26 12).symm.trans (by decide +kernel)
private theorem w302At026Chunk13 : wChunk 3 26 13 = true := (Fast.chunk_eq 3 26 13).symm.trans (by decide +kernel)
private theorem w302At026Chunk14 : wChunk 3 26 14 = true := (Fast.chunk_eq 3 26 14).symm.trans (by decide +kernel)
private theorem w302At026 : (wTest 3) 26 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 3 26) = true
  simp only [List.all_cons,List.all_nil,w302At026Chunk00,w302At026Chunk01,w302At026Chunk02,w302At026Chunk03,w302At026Chunk04,w302At026Chunk05,w302At026Chunk06,w302At026Chunk07,w302At026Chunk08,w302At026Chunk09,w302At026Chunk10,w302At026Chunk11,w302At026Chunk12,w302At026Chunk13,w302At026Chunk14,Bool.and_self]
theorem w302Pass : w302Ids.all (wTest 3) = true := by
  simp only [w302Ids,List.all_cons,List.all_nil,w302At018,w302At019,w302At020,w302At021,w302At022,w302At023,w302At024,w302At025,w302At026,Bool.and_self]

end Frankl.Certificate.Data
