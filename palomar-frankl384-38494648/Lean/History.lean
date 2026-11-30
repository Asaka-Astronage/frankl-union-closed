module

public import OutputEntropy
public import Family

@[expose] public section

namespace Frankl
open Finset Real
noncomputable section
namespace Law
variable {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K]

theorem exists_map_pos (p : Law Ω) (f : Ω → K) (k : K) (h : 0 < (p.map f).mass k) :
    ∃ i, 0 < p.mass i ∧ f i = k := by
  by_contra! no
  rw [map_mass] at h
  have hz (i : Ω) : (if f i=k then p.mass i else 0) = 0 := by
    split_ifs with e
    · by_contra ne
      exact no i (lt_of_le_of_ne (p.nonneg i) (Ne.symm ne)) e
    · rfl
  simp only [hz,sum_const_zero,lt_irrefl] at h

end Law
namespace Coupling
variable {Ω K : Type*} [Fintype Ω] [Fintype K] [DecidableEq K] {p q : Law Ω}
def castLaw (J : Coupling p) (h : p=q) : Coupling q := h ▸ J
@[simp] theorem cast_law (J : Coupling p) (h : p=q) : (J.castLaw h).law=J.law := by subst q; rfl
@[simp] theorem cast_control (J : Coupling p) (h : p=q) (rho : ℝ) :
    (J.castLaw h).Control rho ↔ J.Control rho := by subst q; rfl

def map (J : Coupling p) (f : Ω → K) : Coupling (p.map f) := J.rounded (fun i => Law.point (f i))

theorem map_mean (J : Coupling p) (f : Ω → K) (g : K → K → ℝ) :
    (J.map f).mean g = J.mean (fun i j => g (f i) (f j)) := by
  change (J.rounded (fun i => Law.point (f i))).mean g = _
  rw [J.rounded_mean (fun i => Law.point (f i)) g]; simp

theorem map_law (J : Coupling p) (f : Ω → K) :
    (J.map f).law = J.law.map (fun s => (f s.1,f s.2)) := by
  apply Law.eq_of_mean; intro g
  rw [Law.map_mean,law_mean_uncurry,law_mean_uncurry,map_mean]; rfl

theorem map_control (J : Coupling p) (f : Ω → K) {rho : ℝ} (h : J.Control rho) (hn : 0 ≤ rho) :
    (J.map f).Control rho := J.rounded_control h hn _

theorem mass_le_fst (J : Coupling p) (i j : Ω) : J.mass i j ≤ p.mass i := by
  rw [← J.row i]; exact single_le_sum (fun t _ => J.nonneg i t) (mem_univ j)

theorem mass_le_snd (J : Coupling p) (i j : Ω) : J.mass i j ≤ p.mass j := by
  rw [J.symm]; exact J.mass_le_fst .. 

end Coupling

namespace History
variable {α Ω : Type*} [DecidableEq α] [Fintype α] [Fintype Ω]

def absent (i : α) (A : Finset α) := decide (i ∉ A)
def trace (P A : Finset α) := A ∩ P
def addBit (i : α) (s : Finset α × Bool) := if s.2 then s.1 else insert i s.1
def eraseBit (i : α) (a : Finset α) := (a.erase i,absent i a)

omit [Fintype α] in
theorem trace_insert (P A : Finset α) (i : α) :
    addBit i (trace P A,absent i A) = trace (insert i P) A := by
  ext v
  by_cases hi : i∈A <;> by_cases e : v=i <;> simp_all [trace,addBit,absent,or_and_left]

omit [Fintype α] in
theorem erase_trace (P A : Finset α) (i : α) (fresh : i∉P) :
    eraseBit i (trace (insert i P) A) = (trace P A,absent i A) := by
  apply Prod.ext
  · ext v
    by_cases e : v=i <;> simp_all [eraseBit,trace]
  · simp [eraseBit,trace,absent]

omit [Fintype α] in
theorem erase_union (i : α) (s t : Finset α × Bool) (hs : i ∉ s.1) (ht : i ∉ t.1) :
    eraseBit i (addBit i s ∪ addBit i t) = (s.1 ∪ t.1, s.2 && t.2) := by
  rcases s with ⟨a,e⟩; rcases t with ⟨b,u⟩
  change i∉a at hs; change i∉b at ht
  apply Prod.ext
  · ext v
    by_cases eq : v=i <;> cases e <;> cases u <;> simp_all [eraseBit,addBit]
  · cases e <;> cases u <;> simp [eraseBit,addBit,absent,hs,ht]

variable (p : Law Ω) (A : Ω → Finset α)
def obs (P : Finset α) := trace P ∘ A
def state (P : Finset α) := p.map (obs A P)
def bit (i : α) := absent i ∘ A
def rate (P : Finset α) (i : α) := p.rate (obs A P) (bit A i)
theorem rate_bounds (P : Finset α) (i : α) (h : Finset α) : rate p A P i h ∈ Set.Icc (0:ℝ) 1 :=
  p.rate_bound _ _ _
def input (P : Finset α) (i : α) := p.inputEntropy (obs A P) (bit A i)

theorem state_step (P : Finset α) (i : α) :
    ((state p A P).extend (rate p A P i) (rate_bounds p A P i)).map (addBit i) =
      state p A (insert i P) := by
  unfold state rate
  rw [Law.map_step,Law.map_comp]
  congr 1; funext a; exact trace_insert P (A a) i

theorem input_step (P : Finset α) (i : α) (fresh : i∉P) :
    (state p A (insert i P)).entropy = (state p A P).entropy + input p A P i := by
  have paired := p.entropy_bit_step (obs A P) (bit A i)
  change _ = (state p A P).entropy+input p A P i at paired
  rw [← paired]
  apply le_antisymm
  · rw [← state_step]
    unfold state rate
    rw [Law.map_step]
    exact Law.entropy_map_le .. 
  · have inv : (state p A (insert i P)).map (eraseBit i) =
        p.map (fun a => (obs A P a,bit A i a)) := by
      unfold state; rw [Law.map_comp]
      congr 1; funext a; exact erase_trace P (A a) i fresh
    rw [← inv]; exact Law.entropy_map_le ..

theorem input_antitone {P Q : Finset α} (sub : P ⊆ Q) (i : α) :
    input p A Q i ≤ input p A P i := by
  have project : trace P ∘ obs A Q = obs A P := by
    funext a
    simp only [Function.comp_def,trace,obs]
    rw [inter_assoc,inter_eq_right.mpr sub]
  unfold input
  rw [← project]
  exact p.input_refine _ _ _

variable {D : Type*} [Fintype D] {P : Finset α} (J : Coupling (state p A P))
def next (i : α) (u : Finset α → D → ℝ) (ok : Coupling.Allowed (rate p A P i) u) :
    Coupling (state p A (insert i P)) :=
  (((J.extend _ (rate_bounds p A P i) u ok).map (addBit i)).castLaw (state_step p A P i))

theorem next_control {rho : ℝ} (control : J.Control rho) (hn : 0≤rho) (i : α)
    (u : Finset α → D → ℝ) (ok : Coupling.Allowed (rate p A P i) u)
    (norm : ∀ a, Coupling.dot u a a ≤ rho*rate p A P i a*(1-rate p A P i a)) :
    (next p A J i u ok).Control rho := by
  rw [next,Coupling.cast_control]
  exact Coupling.map_control _ _ (J.extend_control control _ _ u ok norm) hn

def unionEntropy := (J.law.map (fun s => s.1 ∪ s.2)).entropy

theorem next_gain (i : α) (fresh : i∉P) (u : Finset α → D → ℝ)
    (ok : Coupling.Allowed (rate p A P i) u) :
    unionEntropy p A J + J.mean (fun a b => binEntropy (rate p A P i a*rate p A P i b+
        Coupling.dot u a b)) ≤ unionEntropy p A (next p A J i u ok) := by
  have gain := J.output_gain _ (rate_bounds p A P i) u ok (fun s => s.1 ∪ s.2)
  apply gain.trans
  let extJ := J.extend _ (rate_bounds p A P i) u ok
  let newLaw := (extJ.map (addBit i)).law.map (fun s => s.1 ∪ s.2)
  have inv : newLaw.map (eraseBit i) = extJ.law.map
      (fun s => (s.1.1 ∪ s.2.1, s.1.2 && s.2.2)) := by
    dsimp [newLaw]; rw [Coupling.map_law,Law.map_comp,Law.map_comp]
    apply Law.map_eq_of_support
    intro s positive
    have old : 0 < J.mass s.1.1 s.2.1 := by
      change 0 < J.mass s.1.1 s.2.1 * _ at positive
      exact pos_of_mul_pos_left positive (ok ..)
    have dis (a : Finset α) (pos : 0 < (state p A P).mass a) : i∉a := by
      obtain ⟨w,_,eq⟩ := p.exists_map_pos (obs A P) a pos
      rw [← eq]; exact fun h => fresh (mem_inter.mp h).2
    exact erase_union i _ _ (dis _ (old.trans_le (J.mass_le_fst ..))) (dis _ (old.trans_le (J.mass_le_snd ..)))
  change (extJ.law.map _).entropy ≤ _
  rw [← inv]
  unfold unionEntropy next
  rw [Coupling.cast_law]
  exact Law.entropy_map_le ..

end History
end
end Frankl
#print axioms Frankl.History.input_step
#print axioms Frankl.History.next_gain
