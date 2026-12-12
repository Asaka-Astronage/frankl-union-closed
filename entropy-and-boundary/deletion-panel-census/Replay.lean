import Scope
open Scope
set_option maxRecDepth 10000
def tests : List Row := [
⟨1,3,5,false,(1072741),(1072742),by decide,by decide⟩,
⟨1,3,5,false,(1072741),(1072742),by decide,by decide⟩,
⟨1,3,5,false,(1072741),(1072742),by decide,by decide⟩,
⟨1,3,5,false,(1072741),(1072742),by decide,by decide⟩,
⟨1,3,5,true,(2417907),(2417908),by decide,by decide⟩,
⟨1,3,5,false,(-2445152),(-2445151),by decide,by decide⟩,
⟨1,3,5,false,(-2445152),(-2445151),by decide,by decide⟩,
⟨1,3,5,false,(-1212775),(-1212774),by decide,by decide⟩,
⟨1,3,5,false,(-1212775),(-1212774),by decide,by decide⟩,
⟨1,3,5,false,(-1),(1),by decide,by decide⟩,
⟨1,1220,1290,true,(57448),(57449),by decide,by decide⟩,
⟨2,1220,1290,true,(-11660245),(-11660244),by decide,by decide⟩,
⟨3,1,2,true,(0),(0),by decide,by decide⟩]
-- 最大頻度38.88%以下の和閉族で、指定の削除手順が選ぶ各パネルの外部項は非負。
example : (⟨1, some 388800, true, false⟩ : Target) = ⟨1, some 388800, true, false⟩ := by decide
example : assess ⟨1, some 388800, true, false⟩ tests = .noEvidence := by decide
example : (⟨1, some 390000, true, false⟩ : Target) ≠ ⟨1, some 388800, true, false⟩ := by decide
example : (⟨1, none, true, false⟩ : Target) ≠ ⟨1, some 388800, true, false⟩ := by decide
example : (⟨1, some 388800, false, false⟩ : Target) ≠ ⟨1, some 388800, true, false⟩ := by decide
example : (⟨1, some 388800, true, true⟩ : Target) ≠ ⟨1, some 388800, true, false⟩ := by decide
example : (⟨2, some 388800, true, false⟩ : Target) ≠ ⟨1, some 388800, true, false⟩ := by decide
-- 頻度制限なしの和閉族で、任意のパネルの外部項は非負。
example : (⟨1, none, false, false⟩ : Target) = ⟨1, none, false, false⟩ := by decide
example : assess ⟨1, none, false, false⟩ tests = .refuted := by decide
-- 頻度制限なしの和閉族で、指定の削除手順が選ぶ各パネルの外部項は非負。
example : (⟨1, none, true, false⟩ : Target) = ⟨1, none, true, false⟩ := by decide
example : assess ⟨1, none, true, false⟩ tests = .openCase := by decide
-- 最大頻度38.88%以下の和閉族で、任意のパネルの外部項は非負。
example : (⟨1, some 388800, false, false⟩ : Target) = ⟨1, some 388800, false, false⟩ := by decide
example : assess ⟨1, some 388800, false, false⟩ tests = .noEvidence := by decide
-- 最大頻度60%以下の和閉族で、任意のパネルの外部項は非負。
example : (⟨1, some 600000, false, false⟩ : Target) = ⟨1, some 600000, false, false⟩ := by decide
example : assess ⟨1, some 600000, false, false⟩ tests = .refuted := by decide
-- 最大頻度59.9999%以下の和閉族で、任意のパネルの外部項は非負。
example : (⟨1, some 599999, false, false⟩ : Target) = ⟨1, some 599999, false, false⟩ := by decide
example : assess ⟨1, some 599999, false, false⟩ tests = .noEvidence := by decide
-- 頻度制限なしの和閉族で、指定の削除手順が選ぶ各パネルの外部項は非負。
example : (⟨2, none, true, false⟩ : Target) = ⟨2, none, true, false⟩ := by decide
example : assess ⟨2, none, true, false⟩ tests = .refuted := by decide
-- 最大頻度39.1%以下の和閉族で、指定の削除手順が選ぶ各パネルの外部項は非負。
example : (⟨2, some 391000, true, false⟩ : Target) = ⟨2, some 391000, true, false⟩ := by decide
example : assess ⟨2, some 391000, true, false⟩ tests = .noEvidence := by decide
-- 頻度制限なしの和閉族で、指定の削除手順が選ぶ各パネルの外部項は非負。
example : (⟨3, none, true, false⟩ : Target) = ⟨3, none, true, false⟩ := by decide
example : assess ⟨3, none, true, false⟩ tests = .openCase := by decide
-- 頻度制限なしの和閉族で、指定の削除手順が選ぶ各パネルの外部項は正。
example : (⟨3, none, true, true⟩ : Target) = ⟨3, none, true, true⟩ := by decide
example : assess ⟨3, none, true, true⟩ tests = .refuted := by decide
