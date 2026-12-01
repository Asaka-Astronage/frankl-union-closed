module

public import Clock0905.TailData.B00Valid
public import Clock0905.TailData.B01Valid
public import Clock0905.TailData.B02Valid
public import Clock0905.TailData.B03Valid
public import Clock0905.TailData.B04Valid
public import Clock0905.TailData.B05Valid
public import Clock0905.TailData.B06Valid
public import Clock0905.TailData.B07Valid
public import Clock0905.TailData.B08Valid
public import Clock0905.TailData.B09Valid
public import Clock0905.TailData.B10Valid
public import Clock0905.TailData.B11Valid
public import Clock0905.TailData.B12Valid
public import Clock0905.TailData.B13Valid
public import Clock0905.TailData.B14Valid
public import Clock0905.TailData.B15Valid
public import Clock0905.TailData.B16Valid
public import Clock0905.TailData.B17Valid
public import Clock0905.TailData.B18Valid
public import Clock0905.TailData.B19Valid
public import Clock0905.TailData.B20Valid
public import Clock0905.TailData.B21Valid
public import Clock0905.TailData.B22Valid
public import Clock0905.TailData.B23Valid
public import Clock0905.TailData.B24Valid
public import Clock0905.TailData.B25Valid
public import Clock0905.TailData.B26Valid
public import Clock0905.TailData.B27Valid
public import Clock0905.TailData.B28Valid
public import Clock0905.TailData.B29Valid
public import Clock0905.TailData.B30Valid
public import Clock0905.TailData.PartTables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem allPartsValid (k : Fin 31) (b : Fin 123) : batchTest partLists[k] b partTables[k][b] = true := by
  fin_cases k
  · exact batch0OK b
  · exact batch1OK b
  · exact batch2OK b
  · exact batch3OK b
  · exact batch4OK b
  · exact batch5OK b
  · exact batch6OK b
  · exact batch7OK b
  · exact batch8OK b
  · exact batch9OK b
  · exact batch10OK b
  · exact batch11OK b
  · exact batch12OK b
  · exact batch13OK b
  · exact batch14OK b
  · exact batch15OK b
  · exact batch16OK b
  · exact batch17OK b
  · exact batch18OK b
  · exact batch19OK b
  · exact batch20OK b
  · exact batch21OK b
  · exact batch22OK b
  · exact batch23OK b
  · exact batch24OK b
  · exact batch25OK b
  · exact batch26OK b
  · exact batch27OK b
  · exact batch28OK b
  · exact batch29OK b
  · exact batch30OK b

end Frankl.Clock0905.Data
