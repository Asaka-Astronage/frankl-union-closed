module

public import AffineTail
public import Candidate

@[expose] public section

namespace Frankl.Compact
open Certificate Certificate.Data GridRounding History
noncomputable section
set_option maxRecDepth 16000
set_option maxHeartbeats 500000
abbrev curveWeight : ℕ := 90062606316
abbrev specWeight : ℕ := 9937393684
abbrev blendWeight : ℕ := 8605644623
abbrev entropyWeight : ℤ := -100000414369
abbrev finiteA : ℕ := 8066715734
abbrev finiteB : ℕ := 2525777533
abbrev finiteC : ℕ := 193754226

def curveQ (b i j : ℕ) : ℚ :=
  productLo i j - value tables (.curveError 7 b) i j - value tables (.curveError 7 b) j i -
    (((pt i).hiQ-(pt i).loQ)+((pt j).hiQ-(pt j).loQ))/2

def middleQ (i j : ℕ) : ℚ := finiteA*value tables (.finite 3) i j +
  finiteB*value tables (.finite 7) i j + finiteC*value tables (.finite 10) i j

def commonQ (b i j : ℕ) : ℚ := curveWeight*curveQ b i j+specWeight*value tables (.spectral b) i j+
  if b=3 then middleQ i j else 0

def midForm (i j : GridRounding.N) : ℝ := finiteA*finiteForm 3 i j +
  finiteB*finiteForm 7 i j + finiteC*finiteForm 10 i j

private theorem cast_charge (k b : ℕ) (n m : GridRounding.N) :
    (value tables (.curveError k b) n m:ℝ)=charge k b n m := by
  change ((max 0 (1/2-Certificate.alphaRatio (pt (min (n.val+1) 140)).xQ (pt (m.val-1)).xQ)*
    (height k b n)^2:ℚ):ℝ)=_
  unfold charge nodePenalty Mesh.penalty Mesh.ratio Certificate.alphaRatio x
  push_cast; rfl

theorem common_cast (b : Fin 4) (i j : GridRounding.N) :
    (commonQ b i j:ℝ) = curveWeight*curve 7 b i j+specWeight*spectralForm b i j+
      if b.val=3 then midForm i j else 0 := by
  simp only [commonQ,curveQ,Rat.cast_add,Rat.cast_mul,Rat.cast_sub,Rat.cast_div,Rat.cast_ofNat,
    Rat.cast_natCast,cast_charge,apply_ite ((↑) : ℚ → ℝ),Rat.cast_zero]
  change _+_+(if _ then _ else _) = _
  by_cases h : b.val=3
  · simp only [h,if_true,middleQ,midForm,Rat.cast_add,Rat.cast_mul,Rat.cast_natCast]
    rfl
  · simp only [h,if_false]; rfl

structure CommonRow where
  block : ℕ
  index : ℕ
  tab : Packed.Table
  valid : tab.valid=true
  lower : ∀ j : GridRounding.N, (tab.get j:ℚ) ≤ commonQ block index j

end
end Frankl.Compact
