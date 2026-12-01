module

public import CertData.Products
public import GridGeometry

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

open Frankl.Grid
def nodeOKAt (i : ℕ) := endpointOK (pt i)
def cellOKAt (i : ℕ) := cellOK (pt i) (pt (i+1))
def profileOKAt (i : ℕ) := activeProfiles.all (fun k => stages.all (fun b =>
  heightsOK (pt i) (pt (i+1)) (height k b i) (height k b (i+1))))
def productOK (i j : ℕ) := decide (productLo i j ≤ (hBounds ((pt i).xQ*(pt j).xQ)).1)
def productOKAt (i : ℕ) := (List.range (141-i)).all (fun d => productOK i (i+d))
theorem gridMatch : points.toList.map Point.x = Frankl.Grid.baseGrid := by decide +kernel

end Frankl.Certificate.Data
