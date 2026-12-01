module

public import Clock0905.CommonMatrix

@[expose] public section

namespace Clock0905Private.CommonDispatch
end Clock0905Private.CommonDispatch
open Clock0905Private.CommonDispatch

namespace Frankl.Clock0905
open Data
noncomputable section
set_option maxRecDepth 8000

def blockStage (b : Fin 123) : Fin 123 := if b.val < 32 then 0 else if b.val < 64 then 32 else if b.val < 122 then 64 else 122

theorem _root_.Clock0905Private.CommonDispatch.mesh_blocks : ∀ b : Fin 123, meshIndex[(7:Fin 12)][b] = meshIndex[(7:Fin 12)][blockStage b] := by decide +kernel
theorem _root_.Clock0905Private.CommonDispatch.spec_blocks : ∀ b : Fin 123, spectralIndex[b] = spectralIndex[blockStage b] := by decide +kernel
theorem _root_.Clock0905Private.CommonDispatch.mid_blocks : ∀ b : Fin 123, decide (b=Fin.last 122)=decide (blockStage b=Fin.last 122) := by decide +kernel

theorem common_at_block (b : Fin 123) : commonQ b = commonQ (blockStage b) := by
  have h : (b=Fin.last 122) ↔ blockStage b=Fin.last 122 := by
    have m := mid_blocks b
    exact ⟨fun z => of_decide_eq_true (m ▸ decide_eq_true z),fun z => of_decide_eq_true (m.symm ▸ decide_eq_true z)⟩
  have e (i) : height0905 7 b i = height0905 7 (blockStage b) i :=
    congrArg (fun k : Fin 40 => meshVectors[k][i]) (mesh_blocks b)
  have f : spectralAt b = spectralAt (blockStage b) :=
    congrArg (fun k : Fin 4 => spectralBlocks[k]) (spec_blocks b)
  funext i j; simp only [commonQ,curveQ,e,f,h]
end
end Frankl.Clock0905
