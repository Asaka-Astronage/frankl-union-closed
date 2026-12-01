module

public import Clock0905.PhysicalFloor

@[expose] public section

namespace Frankl.Clock0905
open Finset Real History Frankl.Order Data
noncomputable section
set_option maxRecDepth 8000
variable {n : ℕ} (F : Finset (Finset (Coords n))) [Nonempty ↥F] (G : Groups F)
def commonAmount (b : Fin 123) := weight b * paired F G b (fun p => commonPhysical b p.1 p.2)
def fstMoment (b : Fin 123) := nodal F G b gridX
def sndMoment (b : Fin 123) := pairValue F G b (fun i j => gridX i*gridX j)
theorem fst_same (b : Fin 122) : fstMoment F G b.castSucc = fstMoment F G (0 : Fin 122).castSucc := by
  change stageValue F G b.castSucc (fun T i => (currentLaw F T i).mean gridX) = stageValue F G (0 : Fin 122).castSucc (fun T i => (currentLaw F T i).mean gridX)
  exact same_rows F G b 0 id
theorem snd_same (b : Fin 122) : sndMoment F G b.castSucc = sndMoment F G (0 : Fin 122).castSucc :=
  same2_rows F G b 0

theorem integrate_floor (r : ColumnAxes) (s : Column) (failure : ∀ i, ¬Frequent (770181/2000000) F i)
    (valid : ∀ i j, (s.floor:ℝ) ≤ s.value r i j) :
    (s.floor:ℝ)*(contexts F G s.stage).size ≤
      commonAmount F G s.stage + nodal F G s.stage s.nodes.real +
       ((s.w.moment:ℝ)*fstMoment F G s.stage + (s.w.second:ℝ)*sndMoment F G s.stage) := by
  let P := paired F G s.stage
  have h := P.mono (f:=fun _ => (s.floor:ℝ)) (g:=fun p => s.value r p.1 p.2) (fun p => valid ..)
  have square (k) : 0 ≤ P (fun p => (s.w.squares k:ℝ)*squareTerm r k p.1 p.2) := by
    rw [P.scale]
    exact mul_nonneg (Nat.cast_nonneg _) (square_rows F G s.stage (fun v => (r.marks k).real v/10^5))
  have loc (t) : P (fun p => localTerm s t p.1 p.2) ≤ 0 := by
    apply local_rows F G failure
    intro v; change 0 ≤ ((s.w.localW t).get v.val:ℝ); exact_mod_cast s.w.nonneg t v
  have sqsum := sum_nonneg (s:=univ) (fun k _ => square k)
  have lsum := sum_nonpos (s:=univ) (fun t _ => loc t)
  simp only [Column.value,P.const,P.add,P.sub,P.sum,P.scale] at h
  simp only [P.scale] at sqsum
  change (s.floor:ℝ)*(paired F G s.stage).size ≤ _ at h
  rw [paired_size] at h
  dsimp only [P] at h sqsum lsum
  simp only [momentPair,paired_nodal] at h
  change _ ≤ weight s.stage*paired F G s.stage (fun p => commonPhysical s.stage p.1 p.2) +
      nodal F G s.stage s.nodes.real + ((s.w.moment:ℝ)*fstMoment F G s.stage +
      (s.w.second:ℝ)*sndMoment F G s.stage) - _ + _ at h
  unfold commonAmount
  linarith only [h,sqsum,lsum]

end
end Frankl.Clock0905
