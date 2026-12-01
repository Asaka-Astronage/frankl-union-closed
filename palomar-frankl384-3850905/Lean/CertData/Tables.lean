module

public import CertData.Products
public import BankData.Finite00
public import BankData.Finite01
public import BankData.Finite02
public import BankData.Finite03
public import BankData.Finite04
public import BankData.Finite05
public import BankData.Finite06
public import BankData.Finite07
public import BankData.Finite08
public import BankData.Finite09
public import BankData.Finite10
public import BankData.Phase73
public import BankData.Phase74
public import BankData.Phase79
public import BankData.Spectral00
public import BankData.Spectral01
public import BankData.Spectral02
public import BankData.Spectral03

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 16000
set_option maxHeartbeats 0

open Frankl.Grid
instance : Inhabited Node := ⟨⟨0,0,[],[],[],0⟩⟩
def tabFinite00 := Finite00.bank.nodes.toArray
def tabFinite01 := Finite01.bank.nodes.toArray
def tabFinite02 := Finite02.bank.nodes.toArray
def tabFinite03 := Finite03.bank.nodes.toArray
def tabFinite04 := Finite04.bank.nodes.toArray
def tabFinite05 := Finite05.bank.nodes.toArray
def tabFinite06 := Finite06.bank.nodes.toArray
def tabFinite07 := Finite07.bank.nodes.toArray
def tabFinite08 := Finite08.bank.nodes.toArray
def tabFinite09 := Finite09.bank.nodes.toArray
def tabFinite10 := Finite10.bank.nodes.toArray
def finiteArray : ℕ → Array Node
  | 0 => tabFinite00
  | 1 => tabFinite01
  | 2 => tabFinite02
  | 3 => tabFinite03
  | 4 => tabFinite04
  | 5 => tabFinite05
  | 6 => tabFinite06
  | 7 => tabFinite07
  | 8 => tabFinite08
  | 9 => tabFinite09
  | 10 => tabFinite10
  | _ => #[]
def finiteNode (b i : ℕ) : Node := (finiteArray b)[i]?.getD default
def tabPhase73 := Phase73.bank.nodes.toArray
def tabPhase74 := Phase74.bank.nodes.toArray
def tabPhase79 := Phase79.bank.nodes.toArray
def phaseArray : ℕ → Array Node
  | 73 => tabPhase73
  | 74 => tabPhase74
  | 79 => tabPhase79
  | _ => #[]
def phaseNode (b i : ℕ) : Node := (phaseArray b)[i]?.getD default
def tabSpectral00 := Spectral00.bank.nodes.toArray
def tabSpectral01 := Spectral01.bank.nodes.toArray
def tabSpectral02 := Spectral02.bank.nodes.toArray
def tabSpectral03 := Spectral03.bank.nodes.toArray
def spectralArray : ℕ → Array Node
  | 0 => tabSpectral00
  | 1 => tabSpectral01
  | 2 => tabSpectral02
  | 3 => tabSpectral03
  | _ => #[]
def spectralNode (b i : ℕ) : Node := (spectralArray b)[i]?.getD default
def tables : Tables := ⟨pt,productLo,height,edge,square,finiteNode,phaseNode,spectralNode,stageOf,tanInfo⟩

end Frankl.Certificate.Data
