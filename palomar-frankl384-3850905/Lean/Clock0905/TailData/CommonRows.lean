module

public import Clock0905.TailData.Common0Rows
public import Clock0905.TailData.Common1Rows
public import Clock0905.TailData.Common2Rows
public import Clock0905.TailData.Common3Rows
public import Clock0905.CommonDispatch

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def commonRows (b : Fin 123) : Vector IntTable 233 := if b.val < 32 then commons0 else if b.val < 64 then commons1 else if b.val < 122 then commons2 else commons3
theorem commonRowsValid (b : Fin 123) (i j : Fin 233) : (commonRows b |>.get i |>.get j.val : ℚ) ≤ commonQ b i j := by
  rw [common_at_block b]; unfold commonRows blockStage; split_ifs
  · exact commons0Valid i j
  · exact commons1Valid i j
  · exact commons2Valid i j
  · exact commons3Valid i j

end Frankl.Clock0905.Data
