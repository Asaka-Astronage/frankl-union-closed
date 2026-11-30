module

public import CertData.NodeAll
public import CertData.CellAll
public import CertData.ProfileAll
public import CertData.ProductAll
public import BitBudget
public import MeshCurve

@[expose] public section

namespace Frankl.GridRounding
open Certificate Certificate.Data Mesh Real Set
noncomputable section
abbrev N := Fin 141
abbrev I := Fin 140

def x (n : N) : ℝ := (pt n).xQ
def lower (n : N) : ℝ := (pt n).loQ
def upper (n : N) : ℝ := (pt n).upQ
def high (n : N) : ℝ := (pt n).hiQ
def D (k b : ℕ) (n : N) : ℝ := high n+(height k b n : ℝ)^2

private theorem atRange {n : ℕ} {f : ℕ → Bool} (proof : (List.range n).all f=true)
    (i : ℕ) (le : i<n) : f i=true := List.all_eq_true.mp proof i (List.mem_range.mpr le)

theorem node_ok (n : N) : endpointOK (pt n) = true := atRange nodeAll _ n.isLt
theorem cell_ok (i : I) : cellOK (pt i) (pt (i.val+1)) = true := atRange cellAll _ i.isLt
theorem profile_ok {k b : ℕ} (mem : k∈activeProfiles) (stage : b<4) (i : I) :
    heightsOK (pt i) (pt (i.val+1)) (height k b i) (height k b (i.val+1))=true := by
  have h := atRange profileAll _ i.isLt
  exact atRange (List.all_eq_true.mp h k mem) b stage

theorem x_range (n : N) : x n ∈ Icc (0:ℝ) 1 := (endpoint_spec (node_ok n)).1
theorem bracket (n : N) : lower n ≤ binEntropy (x n) ∧ binEntropy (x n) ≤ high n ∧
    upper n-lower n ≤ 1/1000 := (endpoint_spec (node_ok n)).2

theorem x_strict : StrictMono x := by
  apply Fin.strictMono_iff_lt_succ.mpr
  intro i
  exact (Rat.cast_lt (K:=ℝ)).mpr (of_decide_eq_true (cell_ok i)).1

theorem product_bound (n m : N) : (productLo n m : ℝ) ≤ binEntropy (x n*x m) := by
  have ord (n m : N) (nm : n≤m) : (productLo n m : ℝ) ≤ binEntropy (x n*x m) := by
    change n.val ≤ m.val at nm
    have row := atRange productAll _ n.isLt
    have eq : n.val + (m.val-n.val)=m.val := by omega
    have val := atRange (f:=fun d => productOK n (n.val+d)) row (m.val-n.val) (by omega)
    rw [eq] at val
    have q0 : 0 ≤ (pt n).xQ*(pt m).xQ := mul_nonneg (of_decide_eq_true (node_ok n)).1 (of_decide_eq_true (node_ok m)).1
    have q1 : (pt n).xQ*(pt m).xQ ≤ 1 := (mul_le_of_le_one_left (of_decide_eq_true (node_ok m)).1
      (of_decide_eq_true (node_ok n)).2.1).trans (of_decide_eq_true (node_ok m)).2.1
    have h := ((Rat.cast_le (K:=ℝ)).mpr (of_decide_eq_true val)).trans (Frankl.Grid.hBounds_sound q0 q1).1
    simpa only [Rat.cast_mul,x] using h
  rcases le_total n m with h | h
  · exact ord n m h
  · simpa only [productLo,min_comm (m:ℕ),max_comm (m:ℕ),mul_comm (x m)] using ord m n h

/-- Choose a positive-width closed cell even when the supplied rate is exactly a node. -/
theorem exists_cell {q : ℝ} (hq : q ∈ Icc (0:ℝ) 1) :
    ∃ i : I, x i.castSucc ≤ q ∧ q ≤ x i.succ := by
  have first : x 0 = 0 := by change ((pt 0).xQ:ℝ)=0; exact_mod_cast (show (pt 0).xQ=0 by decide +kernel)
  have last : x (Fin.last 140) = 1 := by change ((pt 140).xQ:ℝ)=1; exact_mod_cast (show (pt 140).xQ=1 by decide +kernel)
  have scan (n : N) : q ≤ x n → ∃ i : I, x i.castSucc≤q ∧ q≤x i.succ := by
    induction n using Fin.induction with
    | zero =>
      intro h
      refine ⟨0,by simpa [first] using hq.1,h.trans ((x_strict (Fin.castSucc_lt_succ (i:=(0:I)))).le)⟩
    | succ i ih =>
      intro top
      rcases le_total q (x i.castSucc) with prev | bot
      · exact ih prev
      · exact ⟨i,bot,top⟩
  exact scan (Fin.last 140) (last ▸ hq.2)

structure Cell (q : ℝ) where
  idx : I
  t : ℝ
  parameter : t ∈ Icc (0:ℝ) 1
  exact_rate : mix t (x idx.castSucc) (x idx.succ)=q

def cell (q : ℝ) (hq : q ∈ Icc (0:ℝ) 1) : Cell q :=
  let i := (exists_cell hq).choose
  let good := (exists_cell hq).choose_spec
  let l := x i.castSucc
  let r := x i.succ
  have pos : 0<r-l := sub_pos.mpr (x_strict (Fin.castSucc_lt_succ (i:=i)))
  ⟨i,(q-l)/(r-l),⟨div_nonneg (sub_nonneg.mpr good.1) pos.le,(div_le_one pos).mpr (sub_le_sub_right good.2 l)⟩,
    by dsimp [mix]; field_simp [pos.ne']; ring⟩

namespace Cell
variable {q : ℝ} (C : Cell q)
def node (b : Bool) : N := if b then C.idx.succ else C.idx.castSucc
def law := (Law.bern C.t C.parameter).map C.node

theorem mean (f : N → ℝ) : C.law.mean f = mix C.t (f C.idx.castSucc) (f C.idx.succ) := by
  rw [law,Law.map_mean,Law.bern_mean]; rfl

theorem mean_x : C.law.mean x = q := (C.mean x).trans C.exact_rate

theorem input_bounds : C.law.mean lower ≤ binEntropy q ∧ binEntropy q ≤ C.law.mean upper := by
  rw [C.mean,C.mean]
  have h := base_cell (node_ok C.idx.castSucc) (node_ok C.idx.succ) (cell_ok C.idx) C.parameter
  change _ ≤ binEntropy (mix C.t (x C.idx.castSucc) (x C.idx.succ)) ∧ binEntropy (mix C.t (x C.idx.castSucc) (x C.idx.succ)) ≤ _ at h
  rwa [C.exact_rate] at h

theorem gap_profile {k b : ℕ} (mem : k∈activeProfiles) (stage : b<4) :
    binEntropy q-C.law.mean (binEntropy ∘ x) ≤ C.law.mean (fun n => (height k b n:ℝ)^2) := by
  rw [C.mean,C.mean]
  have h := profiled_cell (node_ok C.idx.castSucc) (node_ok C.idx.succ) (cell_ok C.idx) (profile_ok mem stage C.idx) C.parameter
  change binEntropy (mix C.t (x C.idx.castSucc) (x C.idx.succ)) - _ ≤ _ at h
  rwa [C.exact_rate] at h

theorem upper_profile {k b : ℕ} (mem : k∈activeProfiles) (stage : b<4) :
    binEntropy q ≤ C.law.mean (D k b) := by
  have h := C.gap_profile mem stage
  have cmp := C.law.mean_mono (f:=binEntropy ∘ x) (g:=high) (fun n => (bracket n).2.1)
  unfold D; rw [Law.mean_add]
  linarith only [h,cmp]

end Cell
end
end Frankl.GridRounding
#print axioms Frankl.GridRounding.Cell.upper_profile
#print axioms Frankl.GridRounding.product_bound
