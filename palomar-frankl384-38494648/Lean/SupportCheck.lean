module

public import AffineTail
public import CompactData.Banks

@[expose] public section

namespace Frankl.Compact
open GridRounding Reduction Finset
open Packed (Code Table Represents)
open Data (locations locations_valid locations_aligned)
noncomputable section
/-- On cells from start through stop-1, numerator/denominator is one supporting
line for the difference of an alternate lower bound and the baseline. -/
structure Face where
  stop : ℕ
  alt : Candidate
  slope : ℤ
  intercept : ℤ
  den : ℕ

def Face.line (f : Face) := Packed.add (Packed.scale f.slope locations.code) (Packed.fixed f.intercept)
def Face.pass (f : Face) (base bonus : Table) (start : ℕ) : Bool :=
  decide (0<f.den ∧ start<f.stop ∧ f.stop≤140) &&
  Packed.nonneg (Packed.sub (Packed.scale f.den (Packed.sub f.alt.tab.code base.code)) f.line) &&
  (List.range (f.stop-start+1)).all (fun d =>
    let i := start+d
    decide ((f.den:ℤ)*((Packed.digit bonus.data i : ℤ)-bonus.bias) ≤
      f.slope*((Packed.digit locations.data i : ℤ)-locations.bias)+f.intercept))

def facesOK (d c : Table) (start : ℕ) : List Face → Bool
  | [] => decide (start=140)
  | a::s => a.pass d c start && facesOK d c a.stop s

private theorem find_face {d c : Table} {t : I} {fs : List Face} {start : ℕ}
    (pass : facesOK d c start fs=true) (lower : start≤t.val) :
    ∃ (s : ℕ) (a : Face), a.pass d c s=true ∧ s≤t.val ∧ t.val<a.stop := by
  induction fs generalizing start with
  | nil => simp only [facesOK,decide_eq_true_eq] at pass; have := t.isLt; omega
  | cons a fs ih =>
    simp only [facesOK,Bool.and_eq_true] at pass
    by_cases h : t.val<a.stop
    · exact ⟨start,a,pass.1,lower,h⟩
    · exact ih pass.2 (Nat.le_of_not_gt h)

theorem supports {d : Candidate} {c : Table} {fs : List Face} (pass : facesOK d.tab c 0 fs=true) :
    TailSupport (val d.tab) (val c) := by
  constructor
  intro t
  obtain ⟨s,a,good,sl,upper⟩ := find_face pass (Nat.zero_le t.val)
  simp only [Face.pass,Bool.and_eq_true,decide_eq_true_eq] at good
  obtain ⟨⟨⟨pos,_,_⟩,all⟩,ep⟩ := good
  let m : ℝ := a.slope*100000000/((a.den:ℝ)*10^10)
  let b : ℝ := a.intercept/((a.den:ℝ)*10^10)
  have den : 0<(a.den:ℝ) := by exact_mod_cast pos
  have values (v : N) : x v=(locations.get v:ℝ)/100000000 := by
    rw [locations_aligned]; unfold x Certificate.Point.xQ; push_cast; rfl
  have convert_bound (v : N) {u : ℤ} (h : (a.den:ℤ)*u≤a.slope*locations.get v+a.intercept) :
      (u:ℝ)/10^10 ≤ m*x v+b := by
    rw [values]; dsimp [m,b]
    have hr := (Int.cast_le (R:=ℝ)).mpr h
    push_cast at hr
    field_simp [den.ne']; linarith only [hr]
  have endpoint (v : N) (lo : s≤v.val) (hi : v.val≤a.stop) : val c v ≤ m*x v+b := by
    simp only [val,scaleA,Int.cast_pow,Int.cast_ofNat]
    apply convert_bound v (u:=c.get v)
    have idx : v.val-s < a.stop-s+1 := by omega
    have h := of_decide_eq_true (List.all_eq_true.mp ep (v.val-s) (List.mem_range.mpr idx))
    simpa only [Nat.add_sub_of_le lo,Packed.Table.get] using h
  refine ⟨m,b,endpoint _ sl upper.le,endpoint _ (sl.trans (Nat.le_succ _)) upper,?_⟩
  intro Q
  have left := ((locations.rep locations_valid).scale a.slope).add (Packed.rep_fixed a.intercept)
  have right := ((a.alt.tab.rep a.alt.valid).sub (d.tab.rep d.valid)).scale (a.den:ℤ)
  have pt (v : N) : val d.tab v + (m*x v+b) ≤ val a.alt.tab v := by
    have h := Packed.le_of_pass left right all v
    change a.slope*locations.get v+a.intercept ≤ (a.den:ℤ)*(a.alt.tab.get v-d.tab.get v) at h
    have hr := (Int.cast_le (R:=ℝ)).mpr h
    push_cast at hr
    rw [values]; unfold val; dsimp [m,b]; norm_num only [scaleA,Int.cast_pow,Int.cast_ofNat]
    field_simp [den.ne']; linarith only [hr]
  have h := Q.mean_mono pt
  rw [Law.mean_add,Law.mean_add,Law.mean_smul,Law.mean_const] at h
  exact h.trans (a.alt.good Q)

end
end Frankl.Compact
