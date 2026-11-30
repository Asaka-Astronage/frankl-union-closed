module

public import FiberNodes
public import Hinge
public import Priorities

@[expose] public section

namespace Frankl.GridRounding
open Certificate.Data Real Set
noncomputable section
abbrev Bin := Fin 23

theorem edges_strict : StrictMono (fun k : Fin 24 => (edge k : ℝ)) := by
  apply Fin.strictMono_iff_lt_succ.mpr
  have test : (List.range 23).all (fun j => decide (edge j < edge (j+1))) = true := by decide +kernel
  intro j
  exact (Rat.cast_lt (K:=ℝ)).mpr (of_decide_eq_true (List.all_eq_true.mp test j (List.mem_range.mpr j.isLt)))

theorem exists_bin {q : ℝ} (hq : q ∈ Icc (0:ℝ) 1) :
    ∃ k : Bin, (edge k:ℝ) ≤ q ∧ q ≤ (edge (k.val+1):ℝ) ∧ (q < (edge (k.val+1):ℝ) ∨ k.val=22) := by
  have start : (edge 0:ℝ)=0 := by exact_mod_cast (show edge 0=0 by decide +kernel)
  have endp : (edge 23:ℝ)=1 := by exact_mod_cast (show edge 23=1 by decide +kernel)
  rcases hq.2.lt_or_eq with below | top
  · have scan (n : Fin 24) : q < (edge n:ℝ) →
        ∃ k : Bin, (edge k:ℝ) ≤ q ∧ q < (edge (k.val+1):ℝ) := by
      induction n using Fin.induction with
      | zero => intro h; exact False.elim ((not_lt_of_ge hq.1) (start ▸ h))
      | succ k ih =>
        intro h
        rcases le_or_gt (edge k:ℝ) q with lower | prev
        · exact ⟨k,lower,h⟩
        · exact ih prev
    obtain ⟨k,l,r⟩ := scan (Fin.last 23) (by exact endp ▸ below)
    exact ⟨k,l,r.le,Or.inl r⟩
  · refine ⟨22,?_,?_,Or.inr rfl⟩
    · rw [top,← endp]; exact (edges_strict (show (22:Fin 24)<23 by decide)).le
    · change q ≤ (edge 23:ℝ); rw [endp]; exact hq.2

def binOf (q : ℝ) (hq : q∈Icc (0:ℝ) 1) : Bin := (exists_bin hq).choose

theorem bin_range (q : ℝ) (hq : q∈Icc (0:ℝ) 1) :
    q ∈ Icc (edge (binOf q hq):ℝ) (edge ((binOf q hq).val+1):ℝ) :=
  ⟨(exists_bin hq).choose_spec.1,(exists_bin hq).choose_spec.2.1⟩

theorem phi_mean {Ω : Type*} [Fintype Ω] (p : Law Ω) (f : Ω → ℝ) (u : ℝ) :
    phi u (p.mean f) ≤ p.mean (fun a => phi u (f a)) := by
  apply max_le (p.mean_nonneg (fun _ => le_max_left ..))
  have e := p.mean_sub f (fun _ => u)
  rw [p.mean_const] at e
  rw [← e]
  exact p.mean_mono (fun _ => le_max_right ..)

end
end Frankl.GridRounding

namespace Frankl.History
open Finset GridRounding Certificate.Data
noncomputable section
variable {Ω α : Type*} [Fintype Ω] [Fintype α] [DecidableEq α]
variable (p : Law Ω) (A : Ω → Finset α) (S P : Finset α) (i : α)

def tag (h : Finset α) : Bin := binOf (rate p A S i h) (rate_bounds p A S i h)

/-- The unnormalized bin/node integral for a fixed coordinate, labeling, and boundary. -/
def packet (k : Bin) (g : N → ℝ) :=
  (state p A S).mean (fun h => if tag p A S i h=k then (fiberNodes p A P i S h).mean g else 0)

theorem packet_sum (g : Bin → N → ℝ) :
    ∑ k, packet p A S P i k (g k) =
    (state p A S).mean (fun h => (fiberNodes p A P i S h).mean (g (tag p A S i h))) := by
  unfold packet
  rw [← Law.mean_sum]; simp

theorem packet_marg (g : N → ℝ) :
    ∑ k, packet p A S P i k g = (nodes p A P i).mean g := by
  rw [packet_sum p A S P i (fun _ => g),← node_mixture p A P i S,Law.mix_mean]

theorem packet_mass (k : Bin) :
    packet p A S P i k (fun _ => 1) =
    (state p A S).mean (fun h => if tag p A S i h=k then 1 else 0) := by
  simp only [packet,Law.mean_const]

theorem packet_first (sub : S⊆P) (k : Bin) :
    packet p A S P i k x =
    (state p A S).mean (fun h => if tag p A S i h=k then rate p A S i h else 0) := by
  simp only [packet,fiber_node_x p A P i sub]

theorem bin_drift (sub : S⊆P) (k : Bin) :
    packet p A S P i k (fun n => (edge k:ℝ)-x n) ≤ 0 ∧
    packet p A S P i k (fun n => x n-(edge (k.val+1):ℝ)) ≤ 0 := by
  have bounds (h : Finset α) (eq : tag p A S i h=k) :
      rate p A S i h ∈ Set.Icc (edge k:ℝ) (edge (k.val+1):ℝ) := by
    rw [← eq]; exact bin_range .. 
  simp only [packet,Law.mean_sub,Law.mean_const,fiber_node_x p A P i sub]
  constructor <;> apply le_trans _ (le_of_eq ((state p A S).mean_const 0)) <;> apply Law.mean_mono <;> intro h <;> split_ifs with eq
  · exact sub_nonpos.mpr (bounds h eq).1
  · exact le_rfl
  · exact sub_nonpos.mpr (bounds h eq).2
  · exact le_rfl

/-- T2 before averaging over the other coordinates' stage labels. -/
theorem bin_stop (before : Finset α) (prev : before⊆S) (later : S⊆P) (u : ℚ) :
    (nodes p A before i).mean (old u) ≤ ∑ k, packet p A S P i k (fun n => stopLine u k (x n)) := by
  have left : (nodes p A before i).mean (old u) ≤
      (state p A before).mean (fun h => phi u (rate p A before i h)) := by
    rw [nodes,Law.mix_mean]
    exact Law.mean_mono _ fun h => old_cell (roundedCell p A before i h) u
  have mid : (state p A before).mean (fun h => phi u (rate p A before i h)) ≤
      (state p A S).mean (fun h => phi u (rate p A S i h)) := by
    change _ ≤ (p.map (obs A S)).mean _
    rw [Law.map_mean,
      ← p.tower (obs A before) ((fun h => phi u (rate p A S i h)) ∘ obs A S)]
    apply Law.mean_mono; intro h
    have j := phi_mean (fiberLaw p A before h) (fun w => rate p A S i (obs A S w)) u
    rw [rate_tower p A i prev] at j
    exact j
  apply (left.trans mid).trans
  rw [packet_sum]
  apply Law.mean_mono; intro h
  rw [mean_chord,fiber_node_x p A P i later]
  exact chord_above u _ (bin_range ..)

end
end Frankl.History
#print axioms Frankl.History.bin_stop
#print axioms Frankl.History.bin_drift
