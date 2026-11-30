module

public import CertData.Fast.CompareProducts00
public import CertData.Fast.CompareProducts01
public import CertData.Fast.CompareProducts02
public import CertData.Fast.CompareProducts03
public import CertData.Fast.CompareProducts04
public import CertData.Fast.CompareProducts05
public import CertData.Fast.CompareProducts06
public import CertData.Fast.CompareProducts07
public import CertData.Fast.CompareProducts08
public import CertData.Fast.CompareProducts09
public import CertData.Fast.CompareProducts10
public import CertData.Fast.CompareProducts11

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

private theorem rowGroup00 : ([0,1,2,3,4,5,6,7,8,9,10,11]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow000,productRow001,productRow002,productRow003,productRow004,productRow005,productRow006,productRow007,productRow008,productRow009,productRow010,productRow011,Bool.and_self]
private theorem rowGroup01 : ([12,13,14,15,16,17,18,19,20,21,22,23]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow012,productRow013,productRow014,productRow015,productRow016,productRow017,productRow018,productRow019,productRow020,productRow021,productRow022,productRow023,Bool.and_self]
private theorem rowGroup02 : ([24,25,26,27,28,29,30,31,32,33,34,35]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow024,productRow025,productRow026,productRow027,productRow028,productRow029,productRow030,productRow031,productRow032,productRow033,productRow034,productRow035,Bool.and_self]
private theorem rowGroup03 : ([36,37,38,39,40,41,42,43,44,45,46,47]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow036,productRow037,productRow038,productRow039,productRow040,productRow041,productRow042,productRow043,productRow044,productRow045,productRow046,productRow047,Bool.and_self]
private theorem rowGroup04 : ([48,49,50,51,52,53,54,55,56,57,58,59]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow048,productRow049,productRow050,productRow051,productRow052,productRow053,productRow054,productRow055,productRow056,productRow057,productRow058,productRow059,Bool.and_self]
private theorem rowGroup05 : ([60,61,62,63,64,65,66,67,68,69,70,71]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow060,productRow061,productRow062,productRow063,productRow064,productRow065,productRow066,productRow067,productRow068,productRow069,productRow070,productRow071,Bool.and_self]
private theorem rowGroup06 : ([72,73,74,75,76,77,78,79,80,81,82,83]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow072,productRow073,productRow074,productRow075,productRow076,productRow077,productRow078,productRow079,productRow080,productRow081,productRow082,productRow083,Bool.and_self]
private theorem rowGroup07 : ([84,85,86,87,88,89,90,91,92,93,94,95]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow084,productRow085,productRow086,productRow087,productRow088,productRow089,productRow090,productRow091,productRow092,productRow093,productRow094,productRow095,Bool.and_self]
private theorem rowGroup08 : ([96,97,98,99,100,101,102,103,104,105,106,107]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow096,productRow097,productRow098,productRow099,productRow100,productRow101,productRow102,productRow103,productRow104,productRow105,productRow106,productRow107,Bool.and_self]
private theorem rowGroup09 : ([108,109,110,111,112,113,114,115,116,117,118,119]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow108,productRow109,productRow110,productRow111,productRow112,productRow113,productRow114,productRow115,productRow116,productRow117,productRow118,productRow119,Bool.and_self]
private theorem rowGroup10 : ([120,121,122,123,124,125,126,127,128,129,130,131]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow120,productRow121,productRow122,productRow123,productRow124,productRow125,productRow126,productRow127,productRow128,productRow129,productRow130,productRow131,Bool.and_self]
private theorem rowGroup11 : ([132,133,134,135,136,137,138,139,140]:List ℕ).all productRowOK=true := by
  simp only [List.all_cons,List.all_nil,productRow132,productRow133,productRow134,productRow135,productRow136,productRow137,productRow138,productRow139,productRow140,Bool.and_self]
theorem productPass : (List.range 141).all productRowOK=true := by
  rw [show List.range 141 = [0,1,2,3,4,5,6,7,8,9,10,11] ++ [12,13,14,15,16,17,18,19,20,21,22,23] ++ [24,25,26,27,28,29,30,31,32,33,34,35] ++ [36,37,38,39,40,41,42,43,44,45,46,47] ++ [48,49,50,51,52,53,54,55,56,57,58,59] ++ [60,61,62,63,64,65,66,67,68,69,70,71] ++ [72,73,74,75,76,77,78,79,80,81,82,83] ++ [84,85,86,87,88,89,90,91,92,93,94,95] ++ [96,97,98,99,100,101,102,103,104,105,106,107] ++ [108,109,110,111,112,113,114,115,116,117,118,119] ++ [120,121,122,123,124,125,126,127,128,129,130,131] ++ [132,133,134,135,136,137,138,139,140] by decide +kernel]
  simp only [List.all_append,rowGroup00,rowGroup01,rowGroup02,rowGroup03,rowGroup04,rowGroup05,rowGroup06,rowGroup07,rowGroup08,rowGroup09,rowGroup10,rowGroup11,Bool.and_self]

end Frankl.Certificate.Data.Fast
