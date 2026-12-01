module

public import Clock0905.TailData.B00Tables
public import Clock0905.TailData.B01Tables
public import Clock0905.TailData.B02Tables
public import Clock0905.TailData.B03Tables
public import Clock0905.TailData.B04Tables
public import Clock0905.TailData.B05Tables
public import Clock0905.TailData.B06Tables
public import Clock0905.TailData.B07Tables
public import Clock0905.TailData.B08Tables
public import Clock0905.TailData.B09Tables
public import Clock0905.TailData.B10Tables
public import Clock0905.TailData.B11Tables
public import Clock0905.TailData.B12Tables
public import Clock0905.TailData.B13Tables
public import Clock0905.TailData.B14Tables
public import Clock0905.TailData.B15Tables
public import Clock0905.TailData.B16Tables
public import Clock0905.TailData.B17Tables
public import Clock0905.TailData.B18Tables
public import Clock0905.TailData.B19Tables
public import Clock0905.TailData.B20Tables
public import Clock0905.TailData.B21Tables
public import Clock0905.TailData.B22Tables
public import Clock0905.TailData.B23Tables
public import Clock0905.TailData.B24Tables
public import Clock0905.TailData.B25Tables
public import Clock0905.TailData.B26Tables
public import Clock0905.TailData.B27Tables
public import Clock0905.TailData.B28Tables
public import Clock0905.TailData.B29Tables
public import Clock0905.TailData.B30Tables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def partLists : Vector (List BookPart) 31 := #v[batch0,batch1,batch2,batch3,batch4,batch5,batch6,batch7,batch8,batch9,batch10,batch11,batch12,batch13,batch14,batch15,batch16,batch17,batch18,batch19,batch20,batch21,batch22,batch23,batch24,batch25,batch26,batch27,batch28,batch29,batch30]
def partTables : Vector (Vector IntTable 123) 31 := #v[batch0Tabs,batch1Tabs,batch2Tabs,batch3Tabs,batch4Tabs,batch5Tabs,batch6Tabs,batch7Tabs,batch8Tabs,batch9Tabs,batch10Tabs,batch11Tabs,batch12Tabs,batch13Tabs,batch14Tabs,batch15Tabs,batch16Tabs,batch17Tabs,batch18Tabs,batch19Tabs,batch20Tabs,batch21Tabs,batch22Tabs,batch23Tabs,batch24Tabs,batch25Tabs,batch26Tabs,batch27Tabs,batch28Tabs,batch29Tabs,batch30Tabs]
theorem coverParts : (List.ofFn (fun i : Fin 31 => partLists[i])).flatten = allParts := by decide +kernel

end Frankl.Clock0905.Data
