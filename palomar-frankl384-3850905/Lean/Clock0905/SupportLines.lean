module

public import Clock0905.TailData.Locations

@[expose] public section

namespace Clock0905Private.SupportLines
end Clock0905Private.SupportLines
open Clock0905Private.SupportLines

namespace Frankl.Clock0905
open Finset
noncomputable section

structure GridFace where
  stop : ℕ
  alt : IntTable
  slope : ℤ
  offset : ℤ
  den : ℕ

def GridFace.num (f : GridFace) (v : ℕ) : ℤ := f.slope * grid0905.toArray[v]! + f.offset

def GridFace.blockPass (f : GridFace) (base : IntTable) (b : Bool) : Bool :=
  let lhs := Packed.add (Packed.scale f.slope (Data.locations.block b).code) (Packed.fixed f.offset)
  let rhs := Packed.scale (f.den:ℤ) (Packed.sub (f.alt.block b).code (base.block b).code)
  Packed.nonneg (Packed.sub rhs lhs)

theorem GridFace.global {f : GridFace} {base : IntTable}
    (bl : f.blockPass base false = true) (br : f.blockPass base true = true) (w : Fin 233) :
    f.num w.val ≤ (f.den:ℤ)*(f.alt.get w.val-base.get w.val) := by
  let b := decide (141 ≤ w.val)
  have ok : f.blockPass base b = true := by cases b <;> assumption
  have h := Packed.le_of_pass
    ((((Data.locations.block b).rep (Data.locations.block_ok b)).scale f.slope).add (Packed.rep_fixed f.offset))
    ((((f.alt.block b).rep (f.alt.block_ok b)).sub ((base.block b).rep (base.block_ok b))).scale (f.den:ℤ))
    ok ⟨w.val % 141,Nat.mod_lt _ (by decide)⟩
  dsimp only [b] at h
  simp only [IntTable.block_get,Data.locations_ok] at h
  have g : grid0905.toArray[w.val]! = grid0905[w] := by rw [getElem!_pos]; rfl
  simpa only [GridFace.num,g] using h

def GridFace.pass (f : GridFace) (base bonus : IntTable) (start : ℕ) : Bool :=
  decide (0 < f.den ∧ start < f.stop ∧ f.stop ≤ 232) &&
  (f.blockPass base false && f.blockPass base true) &&
  (List.range (f.stop-start+1)).all (fun k =>
    decide ((f.den:ℤ)*bonus.get (start+k) ≤ f.num (start+k)))

def coverOK (d c : IntTable) (start : ℕ) : List GridFace → Bool
  | [] => decide (start=232)
  | f::fs => f.pass d c start && coverOK d c f.stop fs

theorem _root_.Clock0905Private.SupportLines.covered {d c : IntTable} {k : Fin 232} {fs : List GridFace} {start : ℕ}
    (ok : coverOK d c start fs) (lower : start ≤ k.val) :
    ∃ f ∈ fs, ∃ s, f.pass d c s = true ∧ s ≤ k.val ∧ k.val < f.stop := by
  induction fs generalizing start with
  | nil => simp [coverOK] at ok; omega
  | cons f fs ih =>
    simp only [coverOK,Bool.and_eq_true] at ok
    by_cases h : k.val < f.stop
    · exact ⟨f,List.mem_cons_self ..,start,ok.1,lower,h⟩
    · obtain ⟨g,hg,s,pass,lo,hi⟩ := ih ok.2 (Nat.le_of_not_gt h)
      exact ⟨g,List.mem_cons_of_mem _ hg,s,pass,lo,hi⟩

def Dominates (v : GridValue) (t : IntTable) : Prop :=
  ∀ Q, Q.mean (fun i => (scaled t i:ℝ)) ≤ v Q

structure VerifiedOffer where
  base : IntTable
  bonus : IntTable
  faces : List GridFace
  checked : coverOK base bonus 0 faces = true

structure InsideOffer where
  stage : Fin 121
  profile : Fin 12
  price : ℕ
  offer : VerifiedOffer

theorem _root_.Clock0905Private.SupportLines.grid_fin (v : Fin 233) : grid0905.toArray[v.val]! = grid0905[v] := by
  rw [getElem!_pos]; rfl

theorem VerifiedOffer.support (o : VerifiedOffer) {v : GridValue}
    (sound : ∀ f ∈ o.faces, Dominates v f.alt) :
    CellSupport (scaled o.base) (scaled o.bonus) v := by
  constructor; intro k
  obtain ⟨f,mem,s,ok,lo,hi⟩ := covered o.checked (Nat.zero_le k.val)
  simp only [GridFace.pass,Bool.and_eq_true,decide_eq_true_eq] at ok
  obtain ⟨⟨⟨den,_,_⟩,all⟩,ends⟩ := ok
  let a : ℝ := f.slope * 10^8 / ((f.den:ℝ)*10^10)
  let b : ℝ := f.offset / ((f.den:ℝ)*10^10)
  have denr := Nat.cast_pos (α:=ℝ).mpr den
  have line (w : Fin 233) : a*gridX w+b = (f.num w.val:ℝ)/((f.den:ℝ)*10^10) := by
    simp only [GridFace.num,grid_fin,Int.cast_add,Int.cast_mul,Int.cast_natCast]
    unfold a b gridX
    field_simp; ring
  have ep (w : Fin 233) (low : s ≤ w.val) (high : w.val ≤ f.stop) :
      (scaled o.bonus w:ℝ) ≤ a*gridX w+b := by
    have e := of_decide_eq_true (List.all_eq_true.mp ends (w.val-s) (List.mem_range.mpr (by omega)))
    rw [Nat.add_sub_of_le low] at e
    have h := (Int.cast_le (R:=ℝ)).mpr e
    push_cast at h
    rw [line]; simp only [scaled,Rat.cast_div,Rat.cast_intCast,Rat.cast_pow,Rat.cast_ofNat]
    apply (div_le_div_iff₀ (by norm_num) (by positivity)).mpr
    linarith only [h]
  refine ⟨a,b,ep _ lo hi.le,ep _ (lo.trans (Nat.le_succ _)) hi,?_⟩
  intro Q
  have node (w : Fin 233) : (scaled o.base w:ℝ) + (a*gridX w+b) ≤ (scaled f.alt w:ℝ) := by
    have z := f.global all.1 all.2 w
    have h := (Int.cast_le (R:=ℝ)).mpr z
    push_cast at h
    rw [line]; simp only [scaled,Rat.cast_div,Rat.cast_intCast,Rat.cast_pow,Rat.cast_ofNat]
    field_simp [denr.ne']; linarith only [h]
  have h := Q.mean_mono node
  rw [Law.mean_add,Law.mean_add,Law.mean_smul,Law.mean_const] at h
  exact h.trans (sound f mem Q)

end
end Frankl.Clock0905
