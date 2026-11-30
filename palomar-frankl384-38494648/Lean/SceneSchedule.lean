module

public import SceneBounds
public import Independent

@[expose] public section

namespace Frankl.Reduction
open Finset Frankl.Order History GridRounding Certificate.Data
noncomputable section
variable {n : ℕ} {Ω : Type*} [Fintype Ω] {p : Law Ω} {A : Ω → Finset (Fin n)}
namespace Scene
variable (D : Scene p A)
abbrev Cost (n : ℕ) := Coord (Fin n) → ℝ

def expenses (f : Stage → Cost n) (g : Cost n) (θ : Labels n) :=
  (∑ i∈D.H, f (θ i).castSucc (before D.H θ i,i)) +
  visits D.H D.M (f 96) + D.lows g

def total (f : Stage → Cost n) (g : Cost n) := (∑ b,D.stages b (f b))+D.lows g

theorem average_expenses (f : Stage → Cost n) (g : Cost n) :
    (Law.uniform (Labels n)).mean (D.expenses f g) = D.total f g := by
  unfold expenses total
  rw [Law.mean_add,Law.mean_add,Law.mean_const,Law.mean_const,high_average]
  simp only [place_self]
  rw [Fin.sum_univ_castSucc (fun b : Fin 97 => D.stages b (f b))]
  apply congrArg (fun v => v+D.lows g)
  apply congrArg₂ (·+·)
  · apply sum_congr rfl; intro b _
    rw [D.high_stage]; rfl
  · exact congrArg (fun P : Mass (Coord (Fin n)) => P (f 96)) D.mid_stage.symm

theorem high_cost {θ : Labels n} {S : Finset (Fin n)} {xs : List (Fin n)}
    (path : Reads (fun P i => P=before D.H θ i) S xs) (f : Stage → Cost n) :
    cost (fun P i => f (θ i).castSucc (P,i)) S xs =
    ∑ i∈xs.toFinset, f (θ i).castSucc (before D.H θ i,i) := by
  apply cost_sum
  apply reads_mono path; rintro P i _ _ _ rfl; rfl

abbrev inputCost (p : Law Ω) (A : Ω → Finset (Fin n)) : Cost n := fun c => input p A c.1 c.2
abbrev indCost (p : Law Ω) (A : Ω → Finset (Fin n)) : Cost n := fun c => independentGain p A c.1 c.2

theorem const_expenses (θ : Labels n) (f : Cost n) {xs : List (Fin n)}
    (endp : finish ∅ xs=D.H) (path : Reads (fun P i => P=before D.H θ i) ∅ xs) :
    cost (fun P i => f (P,i)) ∅ ((xs++D.M)++D.L)=D.expenses (fun _ => f) f θ := by
  have cover : xs.toFinset=D.H := by simpa [finish] using endp
  rw [cost_append,cost_append,finish_append,endp,D.high_cost path (fun _ => f),cover]; rfl

theorem full_path {pred : Finset (Fin n) → Fin n → Prop} {xs : List (Fin n)}
    (endp : finish ∅ xs=D.H) (path : Reads pred ∅ xs) :
    finish ∅ ((xs++D.M)++D.L)=univ ∧ Reads (fun _ _ => True) ∅ ((xs++D.M)++D.L) := by
  simp only [finish_append,endp,reads_append,D.cover,true_and]
  exact ⟨⟨reads_true path,reads_true D.middle⟩,reads_true D.low⟩

theorem full_input (src : Source p A) (θ : Labels n) :
    D.expenses (fun _ => inputCost p A) (inputCost p A) θ=Real.log src.F.card := by
  obtain ⟨xs,endp,path⟩ := read_priority D.H θ
  obtain ⟨cover,steps⟩ := D.full_path endp path
  have h := walk_input p A _ _ steps
  rw [cover,src.uniformH,initial_entropy,zero_add] at h
  exact (D.const_expenses θ (inputCost p A) endp path).symm.trans h.symm

theorem total_input (src : Source p A) :
    D.total (fun _ => inputCost p A) (inputCost p A) = Real.log src.F.card := by
  rw [← D.average_expenses,show D.expenses (fun _ => inputCost p A) (inputCost p A) =
    (fun _ => Real.log src.F.card) from funext (D.full_input src),Law.mean_const]

theorem total_independent (src : Source p A) :
    D.total (fun _ => indCost p A) (indCost p A) ≤ D.total (fun _ => inputCost p A) (inputCost p A) := by
  rw [← D.average_expenses,← D.average_expenses]
  apply Law.mean_mono; intro θ
  obtain ⟨xs,endp,path⟩ := read_priority D.H θ
  obtain ⟨cover,steps⟩ := D.full_path endp path
  rw [← D.const_expenses θ _ endp path,← D.const_expenses θ _ endp path]
  exact independent_budget p A src.F src.hasMember src.closed src.inF src.uniformH _ cover steps

/-- All costs on a segment are accumulated by a single evolving coupling. -/
def Reach (p : Law Ω) (A : Ω → Finset (Fin n)) (rho : ℝ) (P T : Finset (Fin n)) (gain : ℝ) :=
  ∀ J : Coupling (state p A P), J.Control rho → ∃ K : Coupling (state p A T),
    K.Control rho ∧ unionEntropy p A J+gain ≤ unionEntropy p A K

theorem reach_end {rho : ℝ} {P T : Finset (Fin n)} {xs : List (Fin n)}
    (f : Finset (Fin n) → Fin n → ℝ) (endp : finish P xs=T)
    (step : Reads (fun Q i => Advances p A rho Q i (f Q i)) P xs) :
    Reach p A rho P T (cost f P xs) := endp ▸ walk p A f xs P step

theorem strategy_budget (src : Source p A) {rho : ℝ} (hn : 0≤rho) (f : Stage → Cost n) (g : Cost n)
    (steps : ∀ b P i, i∉P → Advances p A rho P i (f b (P,i)))
    (lo : ∀ P i, i∉P → input p A P i ≤ 9/100 → Advances p A rho P i (g (P,i))) :
    D.total f g ≤ D.total (fun _ => inputCost p A) (inputCost p A) := by
  rw [D.total_input src,← D.average_expenses,← (Law.uniform (Labels n)).mean_const (Real.log src.F.card)]
  apply Law.mean_mono; intro θ
  obtain ⟨xs,endp,path⟩ := read_priority D.H θ
  have cover : xs.toFinset=D.H := by simpa [finish] using endp
  let Q := state p A ∅
  obtain ⟨J,cj,hj⟩ := reach_end (p:=p) (A:=A) (fun P i => f (θ i).castSucc (P,i)) endp
    (reads_mono path (fun P i _ _ fresh _ => steps _ P i fresh)) Q.product (Q.product_control hn)
  obtain ⟨K,ck,hk⟩ := walk p A (fun P i => f 96 (P,i)) D.M D.H
    (reads_mono D.middle (fun P i _ _ fresh _ => steps 96 P i fresh)) J cj
  obtain ⟨Z,_,hz⟩ := reach_end (p:=p) (A:=A) (fun P i => g (P,i)) D.cover
    (reads_mono D.low (fun P i _ _ fresh e => lo P i fresh e)) K ck
  have initial := (Q.product.law.map (fun s => s.1∪s.2)).entropy_nonneg
  change 0≤unionEntropy p A Q.product at initial
  rw [D.high_cost path f,cover] at hj
  change (∑ i∈D.H, f (θ i).castSucc (before D.H θ i,i))+cost (fun P i => f 96 (P,i)) D.H D.M+
    cost (fun P i => g (P,i)) (finish D.H D.M) D.L ≤ _
  linarith only [hj,hk,hz,initial,terminal_bound p A src.hasMember src.closed src.inF Z]

include D in
theorem low_one (P : Finset (Fin n)) (i : Fin n) (fresh : i∉P) (lo : input p A P i ≤ 9/100) :
    Advances p A 1 P i (lowGain p A P i Low.L1) :=
  low_advances p A P i Low.params_one Low.L1_eq (by norm_num [FranklClipped.cutoff]) fresh (D.coord_mean (P,i)) lo

include D in
theorem low_spec (P : Finset (Fin n)) (i : Fin n) (fresh : i∉P) (lo : input p A P i ≤ 9/100) :
    Advances p A (53/100) P i (lowGain p A P i Low.L53) :=
  low_advances p A P i Low.params_spectral Low.L53_eq (by norm_num [FranklClipped.cutoff]) fresh (D.coord_mean (P,i)) lo

theorem finite_budget (src : Source p A) :
    (∑ b,D.gain b)+D.lowV ≤ D.total (fun _ => inputCost p A) (inputCost p A) :=
  D.strategy_budget src (rho:=1) (by norm_num) (fun _ c => bestFinite (nodeLaw p A c))
    (fun c => lowGain p A c.1 c.2 Low.L1) (fun _ P i h => finite_best_step p A P i h) D.low_one

theorem spectral_budget (src : Source p A) :
    (∑ b,D.stages b (fun c => (nodeLaw p A c).iid (spectralForm (profileStage b)))) +
      D.lows (fun c => lowGain p A c.1 c.2 Low.L53) ≤ D.total (fun _ => inputCost p A) (inputCost p A) := by
  apply D.strategy_budget src (rho:=53/100) (by norm_num) (fun b c => (nodeLaw p A c).iid (spectralForm (profileStage b)))
    (fun c => lowGain p A c.1 c.2 Low.L53) _ D.low_spec
  intro b P i fresh
  exact spectral_advances p A P i fresh (by exact (show ∀ i : Fin 4, (i:ℕ)∈spectralIds by decide) (profileStage b))

end Scene
end
end Frankl.Reduction
#print axioms Frankl.Reduction.Scene.spectral_budget
#print axioms Frankl.Reduction.Scene.total_independent
