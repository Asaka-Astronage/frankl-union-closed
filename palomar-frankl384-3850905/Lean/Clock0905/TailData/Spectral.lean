module

public import Clock0905.TailData.Spec0Valid
public import Clock0905.TailData.Spec1Valid
public import Clock0905.TailData.Spec2Valid
public import Clock0905.TailData.Spec3Valid

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def spectralIndex : Vector (Fin 4) 123 := #v[0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,1,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,2,3]
def spectralBlocks : Vector (Subtype (fun B => ∀ i, spectralRow B i = true)) 4 := #v[⟨spec0,spec0Valid⟩,⟨spec1,spec1Valid⟩,⟨spec2,spec2Valid⟩,⟨spec3,spec3Valid⟩]
def spectralAt (j : Fin 123) := spectralBlocks[spectralIndex[j]]

end Frankl.Clock0905.Data
