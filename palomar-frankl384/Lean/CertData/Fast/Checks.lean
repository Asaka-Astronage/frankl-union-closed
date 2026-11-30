module

public import CertData.Fast.Tables

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

deriving instance DecidableEq for Node
def pointOK (i : ℕ) := decide (quickPoint i = pt i)
def keyOK (k : ℕ) := decide (quickBucket k = bucket k)
def prodOK (i j : ℕ) := decide (quickProduct i j = productLo i j)
def productRowOK (i : ℕ) := (List.range 141).all (prodOK i)
def heightOK (k b n : ℕ) := decide (quickHeight k b n = height k b n)
def profileStageOK (x : ℕ) := (List.range 141).all (heightOK (x/4) (x%4))
def finiteOK (k n : ℕ) := decide (quickFinite k n = finiteNode k n)
def finiteRowOK (k : ℕ) := (List.range 141).all (finiteOK k)
def spectralOK (k n : ℕ) := decide (quickSpectral k n = spectralNode k n)
def spectralRowOK (k : ℕ) := (List.range 141).all (spectralOK k)

end Frankl.Certificate.Data.Fast
