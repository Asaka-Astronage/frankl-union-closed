module

public import CertData.Fast.Small
public import CertData.Fast.Profiles
public import CertData.Fast.CompareFinite
public import CertData.Fast.CompareSpectral
public import CertData.Fast.CompareProducts

@[expose] public section

namespace Frankl.Certificate.Data.Fast
open Frankl.Grid
set_option maxRecDepth 32000
set_option maxHeartbeats 0

private theorem atNode {n i : ℕ} {f : ℕ → Bool} (h : (List.range n).all f=true) (hi : i<n) : f i=true :=
  List.all_eq_true.mp h i (List.mem_range.mpr hi)
theorem point_eq (i : ℕ) : quickPoint i=pt i := by
  by_cases h : i<141
  · exact of_decide_eq_true (atNode pointsPass h)
  · simp [quickPoint,h]
theorem bucket_eq (i : ℕ) : quickBucket i=bucket i := by
  by_cases h : i<572
  · exact of_decide_eq_true (atNode keysPass h)
  · simp [quickBucket,h]
theorem finite_eq (k n : ℕ) : quickFinite k n=finiteNode k n := by
  by_cases h : k<10 ∧ n<141
  · exact of_decide_eq_true (atNode (atNode finitePass h.1) h.2)
  · simp [quickFinite,h]
theorem spectral_eq (k n : ℕ) : quickSpectral k n=spectralNode k n := by
  by_cases h : k<4 ∧ n<141
  · exact of_decide_eq_true (atNode (atNode spectralPass h.1) h.2)
  · simp [quickSpectral,h]
theorem height_eq (k b n : ℕ) : quickHeight k b n=height k b n := by
  by_cases h : k<12 ∧ b<4 ∧ n<141
  · have a := atNode heightsPass (i:=4*k+b) (by omega)
    change (List.range _).all (heightOK ((4*k+b)/4) ((4*k+b)%4))=true at a
    rw [show (4*k+b)/4=k by omega,show (4*k+b)%4=b by omega] at a
    exact of_decide_eq_true (atNode a h.2.2)
  · simp [quickHeight,h]
theorem product_eq (i j : ℕ) : quickProduct i j=productLo i j := by
  by_cases h : i<141 ∧ j<141
  · exact of_decide_eq_true (atNode (atNode productPass h.1) h.2)
  · simp [quickProduct,h]
theorem tables_eq : quickTables=tables := by
  simp only [quickTables,funext point_eq,funext (fun i => funext (product_eq i)),
    funext (fun k => funext (fun b => funext (height_eq k b))),
    funext (fun k => funext (finite_eq k)),funext (fun k => funext (spectral_eq k))]
  rfl
theorem chunk_eq (b i c : ℕ) : quickChunk b i c=wChunk b i c := by
  simp only [quickChunk,wChunk,quickAmount,amount,tables_eq,bucket_eq]
  rfl

end Frankl.Certificate.Data.Fast
