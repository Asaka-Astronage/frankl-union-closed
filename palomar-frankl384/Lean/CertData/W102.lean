module

public import CertData.Fast.Equiv

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def w102Ids : List ℕ := [18,19,20,21,22,23,24,25,26]
private theorem w102At018Chunk00 : wChunk 1 18 0 = true := (Fast.chunk_eq 1 18 0).symm.trans (by decide +kernel)
private theorem w102At018Chunk01 : wChunk 1 18 1 = true := (Fast.chunk_eq 1 18 1).symm.trans (by decide +kernel)
private theorem w102At018Chunk02 : wChunk 1 18 2 = true := (Fast.chunk_eq 1 18 2).symm.trans (by decide +kernel)
private theorem w102At018Chunk03 : wChunk 1 18 3 = true := (Fast.chunk_eq 1 18 3).symm.trans (by decide +kernel)
private theorem w102At018Chunk04 : wChunk 1 18 4 = true := (Fast.chunk_eq 1 18 4).symm.trans (by decide +kernel)
private theorem w102At018Chunk05 : wChunk 1 18 5 = true := (Fast.chunk_eq 1 18 5).symm.trans (by decide +kernel)
private theorem w102At018Chunk06 : wChunk 1 18 6 = true := (Fast.chunk_eq 1 18 6).symm.trans (by decide +kernel)
private theorem w102At018Chunk07 : wChunk 1 18 7 = true := (Fast.chunk_eq 1 18 7).symm.trans (by decide +kernel)
private theorem w102At018Chunk08 : wChunk 1 18 8 = true := (Fast.chunk_eq 1 18 8).symm.trans (by decide +kernel)
private theorem w102At018Chunk09 : wChunk 1 18 9 = true := (Fast.chunk_eq 1 18 9).symm.trans (by decide +kernel)
private theorem w102At018Chunk10 : wChunk 1 18 10 = true := (Fast.chunk_eq 1 18 10).symm.trans (by decide +kernel)
private theorem w102At018Chunk11 : wChunk 1 18 11 = true := (Fast.chunk_eq 1 18 11).symm.trans (by decide +kernel)
private theorem w102At018Chunk12 : wChunk 1 18 12 = true := (Fast.chunk_eq 1 18 12).symm.trans (by decide +kernel)
private theorem w102At018Chunk13 : wChunk 1 18 13 = true := (Fast.chunk_eq 1 18 13).symm.trans (by decide +kernel)
private theorem w102At018Chunk14 : wChunk 1 18 14 = true := (Fast.chunk_eq 1 18 14).symm.trans (by decide +kernel)
private theorem w102At018Chunk15 : wChunk 1 18 15 = true := (Fast.chunk_eq 1 18 15).symm.trans (by decide +kernel)
private theorem w102At018 : (wTest 1) 18 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 1 18) = true
  simp only [List.all_cons,List.all_nil,w102At018Chunk00,w102At018Chunk01,w102At018Chunk02,w102At018Chunk03,w102At018Chunk04,w102At018Chunk05,w102At018Chunk06,w102At018Chunk07,w102At018Chunk08,w102At018Chunk09,w102At018Chunk10,w102At018Chunk11,w102At018Chunk12,w102At018Chunk13,w102At018Chunk14,w102At018Chunk15,Bool.and_self]
private theorem w102At019Chunk00 : wChunk 1 19 0 = true := (Fast.chunk_eq 1 19 0).symm.trans (by decide +kernel)
private theorem w102At019Chunk01 : wChunk 1 19 1 = true := (Fast.chunk_eq 1 19 1).symm.trans (by decide +kernel)
private theorem w102At019Chunk02 : wChunk 1 19 2 = true := (Fast.chunk_eq 1 19 2).symm.trans (by decide +kernel)
private theorem w102At019Chunk03 : wChunk 1 19 3 = true := (Fast.chunk_eq 1 19 3).symm.trans (by decide +kernel)
private theorem w102At019Chunk04 : wChunk 1 19 4 = true := (Fast.chunk_eq 1 19 4).symm.trans (by decide +kernel)
private theorem w102At019Chunk05 : wChunk 1 19 5 = true := (Fast.chunk_eq 1 19 5).symm.trans (by decide +kernel)
private theorem w102At019Chunk06 : wChunk 1 19 6 = true := (Fast.chunk_eq 1 19 6).symm.trans (by decide +kernel)
private theorem w102At019Chunk07 : wChunk 1 19 7 = true := (Fast.chunk_eq 1 19 7).symm.trans (by decide +kernel)
private theorem w102At019Chunk08 : wChunk 1 19 8 = true := (Fast.chunk_eq 1 19 8).symm.trans (by decide +kernel)
private theorem w102At019Chunk09 : wChunk 1 19 9 = true := (Fast.chunk_eq 1 19 9).symm.trans (by decide +kernel)
private theorem w102At019Chunk10 : wChunk 1 19 10 = true := (Fast.chunk_eq 1 19 10).symm.trans (by decide +kernel)
private theorem w102At019Chunk11 : wChunk 1 19 11 = true := (Fast.chunk_eq 1 19 11).symm.trans (by decide +kernel)
private theorem w102At019Chunk12 : wChunk 1 19 12 = true := (Fast.chunk_eq 1 19 12).symm.trans (by decide +kernel)
private theorem w102At019Chunk13 : wChunk 1 19 13 = true := (Fast.chunk_eq 1 19 13).symm.trans (by decide +kernel)
private theorem w102At019Chunk14 : wChunk 1 19 14 = true := (Fast.chunk_eq 1 19 14).symm.trans (by decide +kernel)
private theorem w102At019Chunk15 : wChunk 1 19 15 = true := (Fast.chunk_eq 1 19 15).symm.trans (by decide +kernel)
private theorem w102At019 : (wTest 1) 19 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 1 19) = true
  simp only [List.all_cons,List.all_nil,w102At019Chunk00,w102At019Chunk01,w102At019Chunk02,w102At019Chunk03,w102At019Chunk04,w102At019Chunk05,w102At019Chunk06,w102At019Chunk07,w102At019Chunk08,w102At019Chunk09,w102At019Chunk10,w102At019Chunk11,w102At019Chunk12,w102At019Chunk13,w102At019Chunk14,w102At019Chunk15,Bool.and_self]
private theorem w102At020Chunk00 : wChunk 1 20 0 = true := (Fast.chunk_eq 1 20 0).symm.trans (by decide +kernel)
private theorem w102At020Chunk01 : wChunk 1 20 1 = true := (Fast.chunk_eq 1 20 1).symm.trans (by decide +kernel)
private theorem w102At020Chunk02 : wChunk 1 20 2 = true := (Fast.chunk_eq 1 20 2).symm.trans (by decide +kernel)
private theorem w102At020Chunk03 : wChunk 1 20 3 = true := (Fast.chunk_eq 1 20 3).symm.trans (by decide +kernel)
private theorem w102At020Chunk04 : wChunk 1 20 4 = true := (Fast.chunk_eq 1 20 4).symm.trans (by decide +kernel)
private theorem w102At020Chunk05 : wChunk 1 20 5 = true := (Fast.chunk_eq 1 20 5).symm.trans (by decide +kernel)
private theorem w102At020Chunk06 : wChunk 1 20 6 = true := (Fast.chunk_eq 1 20 6).symm.trans (by decide +kernel)
private theorem w102At020Chunk07 : wChunk 1 20 7 = true := (Fast.chunk_eq 1 20 7).symm.trans (by decide +kernel)
private theorem w102At020Chunk08 : wChunk 1 20 8 = true := (Fast.chunk_eq 1 20 8).symm.trans (by decide +kernel)
private theorem w102At020Chunk09 : wChunk 1 20 9 = true := (Fast.chunk_eq 1 20 9).symm.trans (by decide +kernel)
private theorem w102At020Chunk10 : wChunk 1 20 10 = true := (Fast.chunk_eq 1 20 10).symm.trans (by decide +kernel)
private theorem w102At020Chunk11 : wChunk 1 20 11 = true := (Fast.chunk_eq 1 20 11).symm.trans (by decide +kernel)
private theorem w102At020Chunk12 : wChunk 1 20 12 = true := (Fast.chunk_eq 1 20 12).symm.trans (by decide +kernel)
private theorem w102At020Chunk13 : wChunk 1 20 13 = true := (Fast.chunk_eq 1 20 13).symm.trans (by decide +kernel)
private theorem w102At020Chunk14 : wChunk 1 20 14 = true := (Fast.chunk_eq 1 20 14).symm.trans (by decide +kernel)
private theorem w102At020Chunk15 : wChunk 1 20 15 = true := (Fast.chunk_eq 1 20 15).symm.trans (by decide +kernel)
private theorem w102At020 : (wTest 1) 20 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15].all (wChunk 1 20) = true
  simp only [List.all_cons,List.all_nil,w102At020Chunk00,w102At020Chunk01,w102At020Chunk02,w102At020Chunk03,w102At020Chunk04,w102At020Chunk05,w102At020Chunk06,w102At020Chunk07,w102At020Chunk08,w102At020Chunk09,w102At020Chunk10,w102At020Chunk11,w102At020Chunk12,w102At020Chunk13,w102At020Chunk14,w102At020Chunk15,Bool.and_self]
private theorem w102At021Chunk00 : wChunk 1 21 0 = true := (Fast.chunk_eq 1 21 0).symm.trans (by decide +kernel)
private theorem w102At021Chunk01 : wChunk 1 21 1 = true := (Fast.chunk_eq 1 21 1).symm.trans (by decide +kernel)
private theorem w102At021Chunk02 : wChunk 1 21 2 = true := (Fast.chunk_eq 1 21 2).symm.trans (by decide +kernel)
private theorem w102At021Chunk03 : wChunk 1 21 3 = true := (Fast.chunk_eq 1 21 3).symm.trans (by decide +kernel)
private theorem w102At021Chunk04 : wChunk 1 21 4 = true := (Fast.chunk_eq 1 21 4).symm.trans (by decide +kernel)
private theorem w102At021Chunk05 : wChunk 1 21 5 = true := (Fast.chunk_eq 1 21 5).symm.trans (by decide +kernel)
private theorem w102At021Chunk06 : wChunk 1 21 6 = true := (Fast.chunk_eq 1 21 6).symm.trans (by decide +kernel)
private theorem w102At021Chunk07 : wChunk 1 21 7 = true := (Fast.chunk_eq 1 21 7).symm.trans (by decide +kernel)
private theorem w102At021Chunk08 : wChunk 1 21 8 = true := (Fast.chunk_eq 1 21 8).symm.trans (by decide +kernel)
private theorem w102At021Chunk09 : wChunk 1 21 9 = true := (Fast.chunk_eq 1 21 9).symm.trans (by decide +kernel)
private theorem w102At021Chunk10 : wChunk 1 21 10 = true := (Fast.chunk_eq 1 21 10).symm.trans (by decide +kernel)
private theorem w102At021Chunk11 : wChunk 1 21 11 = true := (Fast.chunk_eq 1 21 11).symm.trans (by decide +kernel)
private theorem w102At021Chunk12 : wChunk 1 21 12 = true := (Fast.chunk_eq 1 21 12).symm.trans (by decide +kernel)
private theorem w102At021Chunk13 : wChunk 1 21 13 = true := (Fast.chunk_eq 1 21 13).symm.trans (by decide +kernel)
private theorem w102At021Chunk14 : wChunk 1 21 14 = true := (Fast.chunk_eq 1 21 14).symm.trans (by decide +kernel)
private theorem w102At021 : (wTest 1) 21 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 1 21) = true
  simp only [List.all_cons,List.all_nil,w102At021Chunk00,w102At021Chunk01,w102At021Chunk02,w102At021Chunk03,w102At021Chunk04,w102At021Chunk05,w102At021Chunk06,w102At021Chunk07,w102At021Chunk08,w102At021Chunk09,w102At021Chunk10,w102At021Chunk11,w102At021Chunk12,w102At021Chunk13,w102At021Chunk14,Bool.and_self]
private theorem w102At022Chunk00 : wChunk 1 22 0 = true := (Fast.chunk_eq 1 22 0).symm.trans (by decide +kernel)
private theorem w102At022Chunk01 : wChunk 1 22 1 = true := (Fast.chunk_eq 1 22 1).symm.trans (by decide +kernel)
private theorem w102At022Chunk02 : wChunk 1 22 2 = true := (Fast.chunk_eq 1 22 2).symm.trans (by decide +kernel)
private theorem w102At022Chunk03 : wChunk 1 22 3 = true := (Fast.chunk_eq 1 22 3).symm.trans (by decide +kernel)
private theorem w102At022Chunk04 : wChunk 1 22 4 = true := (Fast.chunk_eq 1 22 4).symm.trans (by decide +kernel)
private theorem w102At022Chunk05 : wChunk 1 22 5 = true := (Fast.chunk_eq 1 22 5).symm.trans (by decide +kernel)
private theorem w102At022Chunk06 : wChunk 1 22 6 = true := (Fast.chunk_eq 1 22 6).symm.trans (by decide +kernel)
private theorem w102At022Chunk07 : wChunk 1 22 7 = true := (Fast.chunk_eq 1 22 7).symm.trans (by decide +kernel)
private theorem w102At022Chunk08 : wChunk 1 22 8 = true := (Fast.chunk_eq 1 22 8).symm.trans (by decide +kernel)
private theorem w102At022Chunk09 : wChunk 1 22 9 = true := (Fast.chunk_eq 1 22 9).symm.trans (by decide +kernel)
private theorem w102At022Chunk10 : wChunk 1 22 10 = true := (Fast.chunk_eq 1 22 10).symm.trans (by decide +kernel)
private theorem w102At022Chunk11 : wChunk 1 22 11 = true := (Fast.chunk_eq 1 22 11).symm.trans (by decide +kernel)
private theorem w102At022Chunk12 : wChunk 1 22 12 = true := (Fast.chunk_eq 1 22 12).symm.trans (by decide +kernel)
private theorem w102At022Chunk13 : wChunk 1 22 13 = true := (Fast.chunk_eq 1 22 13).symm.trans (by decide +kernel)
private theorem w102At022Chunk14 : wChunk 1 22 14 = true := (Fast.chunk_eq 1 22 14).symm.trans (by decide +kernel)
private theorem w102At022 : (wTest 1) 22 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 1 22) = true
  simp only [List.all_cons,List.all_nil,w102At022Chunk00,w102At022Chunk01,w102At022Chunk02,w102At022Chunk03,w102At022Chunk04,w102At022Chunk05,w102At022Chunk06,w102At022Chunk07,w102At022Chunk08,w102At022Chunk09,w102At022Chunk10,w102At022Chunk11,w102At022Chunk12,w102At022Chunk13,w102At022Chunk14,Bool.and_self]
private theorem w102At023Chunk00 : wChunk 1 23 0 = true := (Fast.chunk_eq 1 23 0).symm.trans (by decide +kernel)
private theorem w102At023Chunk01 : wChunk 1 23 1 = true := (Fast.chunk_eq 1 23 1).symm.trans (by decide +kernel)
private theorem w102At023Chunk02 : wChunk 1 23 2 = true := (Fast.chunk_eq 1 23 2).symm.trans (by decide +kernel)
private theorem w102At023Chunk03 : wChunk 1 23 3 = true := (Fast.chunk_eq 1 23 3).symm.trans (by decide +kernel)
private theorem w102At023Chunk04 : wChunk 1 23 4 = true := (Fast.chunk_eq 1 23 4).symm.trans (by decide +kernel)
private theorem w102At023Chunk05 : wChunk 1 23 5 = true := (Fast.chunk_eq 1 23 5).symm.trans (by decide +kernel)
private theorem w102At023Chunk06 : wChunk 1 23 6 = true := (Fast.chunk_eq 1 23 6).symm.trans (by decide +kernel)
private theorem w102At023Chunk07 : wChunk 1 23 7 = true := (Fast.chunk_eq 1 23 7).symm.trans (by decide +kernel)
private theorem w102At023Chunk08 : wChunk 1 23 8 = true := (Fast.chunk_eq 1 23 8).symm.trans (by decide +kernel)
private theorem w102At023Chunk09 : wChunk 1 23 9 = true := (Fast.chunk_eq 1 23 9).symm.trans (by decide +kernel)
private theorem w102At023Chunk10 : wChunk 1 23 10 = true := (Fast.chunk_eq 1 23 10).symm.trans (by decide +kernel)
private theorem w102At023Chunk11 : wChunk 1 23 11 = true := (Fast.chunk_eq 1 23 11).symm.trans (by decide +kernel)
private theorem w102At023Chunk12 : wChunk 1 23 12 = true := (Fast.chunk_eq 1 23 12).symm.trans (by decide +kernel)
private theorem w102At023Chunk13 : wChunk 1 23 13 = true := (Fast.chunk_eq 1 23 13).symm.trans (by decide +kernel)
private theorem w102At023Chunk14 : wChunk 1 23 14 = true := (Fast.chunk_eq 1 23 14).symm.trans (by decide +kernel)
private theorem w102At023 : (wTest 1) 23 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 1 23) = true
  simp only [List.all_cons,List.all_nil,w102At023Chunk00,w102At023Chunk01,w102At023Chunk02,w102At023Chunk03,w102At023Chunk04,w102At023Chunk05,w102At023Chunk06,w102At023Chunk07,w102At023Chunk08,w102At023Chunk09,w102At023Chunk10,w102At023Chunk11,w102At023Chunk12,w102At023Chunk13,w102At023Chunk14,Bool.and_self]
private theorem w102At024Chunk00 : wChunk 1 24 0 = true := (Fast.chunk_eq 1 24 0).symm.trans (by decide +kernel)
private theorem w102At024Chunk01 : wChunk 1 24 1 = true := (Fast.chunk_eq 1 24 1).symm.trans (by decide +kernel)
private theorem w102At024Chunk02 : wChunk 1 24 2 = true := (Fast.chunk_eq 1 24 2).symm.trans (by decide +kernel)
private theorem w102At024Chunk03 : wChunk 1 24 3 = true := (Fast.chunk_eq 1 24 3).symm.trans (by decide +kernel)
private theorem w102At024Chunk04 : wChunk 1 24 4 = true := (Fast.chunk_eq 1 24 4).symm.trans (by decide +kernel)
private theorem w102At024Chunk05 : wChunk 1 24 5 = true := (Fast.chunk_eq 1 24 5).symm.trans (by decide +kernel)
private theorem w102At024Chunk06 : wChunk 1 24 6 = true := (Fast.chunk_eq 1 24 6).symm.trans (by decide +kernel)
private theorem w102At024Chunk07 : wChunk 1 24 7 = true := (Fast.chunk_eq 1 24 7).symm.trans (by decide +kernel)
private theorem w102At024Chunk08 : wChunk 1 24 8 = true := (Fast.chunk_eq 1 24 8).symm.trans (by decide +kernel)
private theorem w102At024Chunk09 : wChunk 1 24 9 = true := (Fast.chunk_eq 1 24 9).symm.trans (by decide +kernel)
private theorem w102At024Chunk10 : wChunk 1 24 10 = true := (Fast.chunk_eq 1 24 10).symm.trans (by decide +kernel)
private theorem w102At024Chunk11 : wChunk 1 24 11 = true := (Fast.chunk_eq 1 24 11).symm.trans (by decide +kernel)
private theorem w102At024Chunk12 : wChunk 1 24 12 = true := (Fast.chunk_eq 1 24 12).symm.trans (by decide +kernel)
private theorem w102At024Chunk13 : wChunk 1 24 13 = true := (Fast.chunk_eq 1 24 13).symm.trans (by decide +kernel)
private theorem w102At024Chunk14 : wChunk 1 24 14 = true := (Fast.chunk_eq 1 24 14).symm.trans (by decide +kernel)
private theorem w102At024 : (wTest 1) 24 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 1 24) = true
  simp only [List.all_cons,List.all_nil,w102At024Chunk00,w102At024Chunk01,w102At024Chunk02,w102At024Chunk03,w102At024Chunk04,w102At024Chunk05,w102At024Chunk06,w102At024Chunk07,w102At024Chunk08,w102At024Chunk09,w102At024Chunk10,w102At024Chunk11,w102At024Chunk12,w102At024Chunk13,w102At024Chunk14,Bool.and_self]
private theorem w102At025Chunk00 : wChunk 1 25 0 = true := (Fast.chunk_eq 1 25 0).symm.trans (by decide +kernel)
private theorem w102At025Chunk01 : wChunk 1 25 1 = true := (Fast.chunk_eq 1 25 1).symm.trans (by decide +kernel)
private theorem w102At025Chunk02 : wChunk 1 25 2 = true := (Fast.chunk_eq 1 25 2).symm.trans (by decide +kernel)
private theorem w102At025Chunk03 : wChunk 1 25 3 = true := (Fast.chunk_eq 1 25 3).symm.trans (by decide +kernel)
private theorem w102At025Chunk04 : wChunk 1 25 4 = true := (Fast.chunk_eq 1 25 4).symm.trans (by decide +kernel)
private theorem w102At025Chunk05 : wChunk 1 25 5 = true := (Fast.chunk_eq 1 25 5).symm.trans (by decide +kernel)
private theorem w102At025Chunk06 : wChunk 1 25 6 = true := (Fast.chunk_eq 1 25 6).symm.trans (by decide +kernel)
private theorem w102At025Chunk07 : wChunk 1 25 7 = true := (Fast.chunk_eq 1 25 7).symm.trans (by decide +kernel)
private theorem w102At025Chunk08 : wChunk 1 25 8 = true := (Fast.chunk_eq 1 25 8).symm.trans (by decide +kernel)
private theorem w102At025Chunk09 : wChunk 1 25 9 = true := (Fast.chunk_eq 1 25 9).symm.trans (by decide +kernel)
private theorem w102At025Chunk10 : wChunk 1 25 10 = true := (Fast.chunk_eq 1 25 10).symm.trans (by decide +kernel)
private theorem w102At025Chunk11 : wChunk 1 25 11 = true := (Fast.chunk_eq 1 25 11).symm.trans (by decide +kernel)
private theorem w102At025Chunk12 : wChunk 1 25 12 = true := (Fast.chunk_eq 1 25 12).symm.trans (by decide +kernel)
private theorem w102At025Chunk13 : wChunk 1 25 13 = true := (Fast.chunk_eq 1 25 13).symm.trans (by decide +kernel)
private theorem w102At025Chunk14 : wChunk 1 25 14 = true := (Fast.chunk_eq 1 25 14).symm.trans (by decide +kernel)
private theorem w102At025 : (wTest 1) 25 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 1 25) = true
  simp only [List.all_cons,List.all_nil,w102At025Chunk00,w102At025Chunk01,w102At025Chunk02,w102At025Chunk03,w102At025Chunk04,w102At025Chunk05,w102At025Chunk06,w102At025Chunk07,w102At025Chunk08,w102At025Chunk09,w102At025Chunk10,w102At025Chunk11,w102At025Chunk12,w102At025Chunk13,w102At025Chunk14,Bool.and_self]
private theorem w102At026Chunk00 : wChunk 1 26 0 = true := (Fast.chunk_eq 1 26 0).symm.trans (by decide +kernel)
private theorem w102At026Chunk01 : wChunk 1 26 1 = true := (Fast.chunk_eq 1 26 1).symm.trans (by decide +kernel)
private theorem w102At026Chunk02 : wChunk 1 26 2 = true := (Fast.chunk_eq 1 26 2).symm.trans (by decide +kernel)
private theorem w102At026Chunk03 : wChunk 1 26 3 = true := (Fast.chunk_eq 1 26 3).symm.trans (by decide +kernel)
private theorem w102At026Chunk04 : wChunk 1 26 4 = true := (Fast.chunk_eq 1 26 4).symm.trans (by decide +kernel)
private theorem w102At026Chunk05 : wChunk 1 26 5 = true := (Fast.chunk_eq 1 26 5).symm.trans (by decide +kernel)
private theorem w102At026Chunk06 : wChunk 1 26 6 = true := (Fast.chunk_eq 1 26 6).symm.trans (by decide +kernel)
private theorem w102At026Chunk07 : wChunk 1 26 7 = true := (Fast.chunk_eq 1 26 7).symm.trans (by decide +kernel)
private theorem w102At026Chunk08 : wChunk 1 26 8 = true := (Fast.chunk_eq 1 26 8).symm.trans (by decide +kernel)
private theorem w102At026Chunk09 : wChunk 1 26 9 = true := (Fast.chunk_eq 1 26 9).symm.trans (by decide +kernel)
private theorem w102At026Chunk10 : wChunk 1 26 10 = true := (Fast.chunk_eq 1 26 10).symm.trans (by decide +kernel)
private theorem w102At026Chunk11 : wChunk 1 26 11 = true := (Fast.chunk_eq 1 26 11).symm.trans (by decide +kernel)
private theorem w102At026Chunk12 : wChunk 1 26 12 = true := (Fast.chunk_eq 1 26 12).symm.trans (by decide +kernel)
private theorem w102At026Chunk13 : wChunk 1 26 13 = true := (Fast.chunk_eq 1 26 13).symm.trans (by decide +kernel)
private theorem w102At026Chunk14 : wChunk 1 26 14 = true := (Fast.chunk_eq 1 26 14).symm.trans (by decide +kernel)
private theorem w102At026 : (wTest 1) 26 = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11,12,13,14].all (wChunk 1 26) = true
  simp only [List.all_cons,List.all_nil,w102At026Chunk00,w102At026Chunk01,w102At026Chunk02,w102At026Chunk03,w102At026Chunk04,w102At026Chunk05,w102At026Chunk06,w102At026Chunk07,w102At026Chunk08,w102At026Chunk09,w102At026Chunk10,w102At026Chunk11,w102At026Chunk12,w102At026Chunk13,w102At026Chunk14,Bool.and_self]
theorem w102Pass : w102Ids.all (wTest 1) = true := by
  simp only [w102Ids,List.all_cons,List.all_nil,w102At018,w102At019,w102At020,w102At021,w102At022,w102At023,w102At024,w102At025,w102At026,Bool.and_self]

end Frankl.Certificate.Data
