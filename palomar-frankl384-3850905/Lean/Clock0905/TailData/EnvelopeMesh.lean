module

public import Clock0905.TailData.EnvelopeMesh00
public import Clock0905.TailData.EnvelopeMesh01
public import Clock0905.TailData.EnvelopeMesh02
public import Clock0905.TailData.EnvelopeMesh03
public import Clock0905.TailData.EnvelopeMesh04
public import Clock0905.TailData.EnvelopeMesh05
public import Clock0905.TailData.EnvelopeMesh06
public import Clock0905.TailData.EnvelopeMesh07
public import Clock0905.TailData.EnvelopeMesh08
public import Clock0905.TailData.EnvelopeMesh09

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def MeshHiTables : Vector IntTable 40 := #v[MeshHi0,MeshHi1,MeshHi2,MeshHi3,MeshHi4,MeshHi5,MeshHi6,MeshHi7,MeshHi8,MeshHi9,MeshHi10,MeshHi11,MeshHi12,MeshHi13,MeshHi14,MeshHi15,MeshHi16,MeshHi17,MeshHi18,MeshHi19,MeshHi20,MeshHi21,MeshHi22,MeshHi23,MeshHi24,MeshHi25,MeshHi26,MeshHi27,MeshHi28,MeshHi29,MeshHi30,MeshHi31,MeshHi32,MeshHi33,MeshHi34,MeshHi35,MeshHi36,MeshHi37,MeshHi38,MeshHi39]
def MeshHi (k : Fin 40) : UpperTable (meshTable hi0905 (fun i => meshVectors[k][i])) := ⟨MeshHiTables[k],by
  fin_cases k
  · exact MeshHi0Ok
  · exact MeshHi1Ok
  · exact MeshHi2Ok
  · exact MeshHi3Ok
  · exact MeshHi4Ok
  · exact MeshHi5Ok
  · exact MeshHi6Ok
  · exact MeshHi7Ok
  · exact MeshHi8Ok
  · exact MeshHi9Ok
  · exact MeshHi10Ok
  · exact MeshHi11Ok
  · exact MeshHi12Ok
  · exact MeshHi13Ok
  · exact MeshHi14Ok
  · exact MeshHi15Ok
  · exact MeshHi16Ok
  · exact MeshHi17Ok
  · exact MeshHi18Ok
  · exact MeshHi19Ok
  · exact MeshHi20Ok
  · exact MeshHi21Ok
  · exact MeshHi22Ok
  · exact MeshHi23Ok
  · exact MeshHi24Ok
  · exact MeshHi25Ok
  · exact MeshHi26Ok
  · exact MeshHi27Ok
  · exact MeshHi28Ok
  · exact MeshHi29Ok
  · exact MeshHi30Ok
  · exact MeshHi31Ok
  · exact MeshHi32Ok
  · exact MeshHi33Ok
  · exact MeshHi34Ok
  · exact MeshHi35Ok
  · exact MeshHi36Ok
  · exact MeshHi37Ok
  · exact MeshHi38Ok
  · exact MeshHi39Ok⟩

end Frankl.Clock0905.Data
