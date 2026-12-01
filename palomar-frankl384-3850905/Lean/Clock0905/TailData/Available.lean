module

public import Clock0905.TailData.Available00
public import Clock0905.TailData.Available01
public import Clock0905.TailData.Available02
public import Clock0905.TailData.Available03
public import Clock0905.TailData.Available04
public import Clock0905.TailData.Available05
public import Clock0905.TailData.Available06
public import Clock0905.TailData.Available07
public import Clock0905.TailData.Available08
public import Clock0905.TailData.Available09
public import Clock0905.TailData.Available10
public import Clock0905.TailData.Available11
public import Clock0905.TailData.Available12
public import Clock0905.TailData.Available13
public import Clock0905.TailData.Available14
public import Clock0905.TailData.Available15

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem insideAvailable (i : Fin 77) : offerIn insideMenu insideRows[i].offer = true := by
  fin_cases i
  · exact available0
  · exact available1
  · exact available2
  · exact available3
  · exact available4
  · exact available5
  · exact available6
  · exact available7
  · exact available8
  · exact available9
  · exact available10
  · exact available11
  · exact available12
  · exact available13
  · exact available14
  · exact available15
  · exact available16
  · exact available17
  · exact available18
  · exact available19
  · exact available20
  · exact available21
  · exact available22
  · exact available23
  · exact available24
  · exact available25
  · exact available26
  · exact available27
  · exact available28
  · exact available29
  · exact available30
  · exact available31
  · exact available32
  · exact available33
  · exact available34
  · exact available35
  · exact available36
  · exact available37
  · exact available38
  · exact available39
  · exact available40
  · exact available41
  · exact available42
  · exact available43
  · exact available44
  · exact available45
  · exact available46
  · exact available47
  · exact available48
  · exact available49
  · exact available50
  · exact available51
  · exact available52
  · exact available53
  · exact available54
  · exact available55
  · exact available56
  · exact available57
  · exact available58
  · exact available59
  · exact available60
  · exact available61
  · exact available62
  · exact available63
  · exact available64
  · exact available65
  · exact available66
  · exact available67
  · exact available68
  · exact available69
  · exact available70
  · exact available71
  · exact available72
  · exact available73
  · exact available74
  · exact available75
  · exact available76

end Frankl.Clock0905.Data
