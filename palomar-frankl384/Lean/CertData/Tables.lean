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
public import BankData.Phase00
public import BankData.Phase01
public import BankData.Phase02
public import BankData.Phase03
public import BankData.Phase05
public import BankData.Phase06
public import BankData.Phase07
public import BankData.Phase08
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
  | _ => #[]
def finiteNode (b i : ℕ) : Node := (finiteArray b)[i]?.getD default
def tabPhase00 := Phase00.bank.nodes.toArray
def tabPhase01 := Phase01.bank.nodes.toArray
def tabPhase02 := Phase02.bank.nodes.toArray
def tabPhase03 := Phase03.bank.nodes.toArray
def tabPhase05 := Phase05.bank.nodes.toArray
def tabPhase06 := Phase06.bank.nodes.toArray
def tabPhase07 := Phase07.bank.nodes.toArray
def tabPhase08 := Phase08.bank.nodes.toArray
def phaseArray : ℕ → Array Node
  | 0 => tabPhase00
  | 1 => tabPhase01
  | 2 => tabPhase02
  | 3 => tabPhase03
  | 5 => tabPhase05
  | 6 => tabPhase06
  | 7 => tabPhase07
  | 8 => tabPhase08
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
