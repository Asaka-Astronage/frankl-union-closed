module

public import FiberNodes
public import Schedule

@[expose] public section

namespace Frankl
open Finset
noncomputable section

/-- Positive finite sums, with possibly unnormalized total mass. All instances below
are built from finite sums of real probabilities. -/
structure Mass (X : Type*) where
  integrate : (X → ℝ) →ₗ[ℝ] ℝ
  positive : ∀ {f : X → ℝ}, (∀ x, 0≤f x) → 0 ≤ integrate f

namespace Mass
variable {X Y T : Type*}
instance : CoeFun (Mass X) (fun _ => (X → ℝ) → ℝ) := ⟨fun P => P.integrate⟩

theorem add (P : Mass X) (f g : X → ℝ) : P (fun x => f x+g x)=P f+P g :=
  P.integrate.map_add f g
theorem sub (P : Mass X) (f g : X → ℝ) : P (fun x => f x-g x)=P f-P g :=
  P.integrate.map_sub f g
theorem scale (P : Mass X) (c : ℝ) (f : X → ℝ) : P (fun x => c*f x)=c*P f :=
  P.integrate.map_smul c f
theorem zero (P : Mass X) : P (fun _ => 0)=0 := P.integrate.map_zero
theorem sum (P : Mass X) (s : Finset T) (f : T → X → ℝ) :
    P (fun x => ∑ i∈s, f i x)=∑ i∈s, P (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [P.zero]
  | insert a s ha ih => simp only [sum_insert ha,P.add,ih]
theorem mono (P : Mass X) {f g : X → ℝ} (le : ∀ x, f x≤g x) : P f ≤ P g := by
  have h := P.positive (f:=fun x => g x-f x) (fun x => sub_nonneg.mpr (le x))
  rw [P.sub] at h; linarith

def size (P : Mass X) := P (fun _ => 1)
theorem const (P : Mass X) (c : ℝ) : P (fun _ => c) = c*P.size := by
  simpa only [mul_one,size] using P.scale c (fun _ => 1)
theorem size_nonneg (P : Mass X) : 0≤P.size := P.positive fun _ => zero_le_one

def law [Fintype X] (p : Law X) : Mass X where
  integrate := { toFun := p.mean
                 map_add' := p.mean_add
                 map_smul' := fun c f => p.mean_smul c f }
  positive := p.mean_nonneg

@[simp] theorem law_apply [Fintype X] (p : Law X) (f : X → ℝ) : law p f=p.mean f := rfl

def map (P : Mass X) (f : X → Y) : Mass Y where
  integrate := { toFun := fun g => P (g ∘ f)
                 map_add' := fun g h => P.add (g ∘ f) (h ∘ f)
                 map_smul' := fun c g => P.scale c (g ∘ f) }
  positive := fun pos => P.positive (fun x => pos (f x))

def bind (P : Mass X) (Q : X → Mass Y) : Mass Y where
  integrate := { toFun := fun f => P (fun x => Q x f)
                 map_add' := fun f g => by change P (fun x => Q x (fun y => f y+g y))=_; simp only [Mass.add]
                 map_smul' := fun c f => by change P (fun x => Q x (fun y => c*f y))=_; simp only [Mass.scale]; rfl }
  positive := fun pos => P.positive (fun x => (Q x).positive pos)

@[simp] theorem map_apply (P : Mass X) (f : X → Y) (g : Y → ℝ) : P.map f g=P (g ∘ f) := rfl
@[simp] theorem bind_apply (P : Mass X) (Q : X → Mass Y) (g : Y → ℝ) :
    P.bind Q g=P (fun x => Q x g) := rfl

def atom [DecidableEq X] (P : Mass X) (x : X) := P (fun y => if y=x then 1 else 0)
theorem atom_nonneg [DecidableEq X] (P : Mass X) (x : X) : 0≤P.atom x :=
  P.positive fun y => by split <;> norm_num

theorem expand [Fintype X] [DecidableEq X] (P : Mass X) (f : X → ℝ) :
    ∑ x, f x*P.atom x=P f := by
  classical
  simp_rw [atom,← P.scale,← P.sum, mul_ite,mul_one,mul_zero]
  simp

theorem univ_atoms [Fintype X] [DecidableEq X] (P : Mass X) : ∑ x,P.atom x=P.size := by
  simpa only [one_mul,size] using P.expand (fun _ => 1)

end Mass
namespace Order
variable {n : ℕ}

abbrev HCtx (n : ℕ) := (i : Fin n) × Others i

def highMass (H : Finset (Fin n)) : Mass (HCtx n) where
  integrate :=
    { toFun := fun f => overHigh H (fun i θ => f ⟨i,θ⟩)
      map_add' := fun f g => overHigh_add H (fun i θ => f ⟨i,θ⟩) (fun i θ => g ⟨i,θ⟩)
      map_smul' := fun c f => overHigh_smul H c (fun i θ => f ⟨i,θ⟩) }
  positive := fun pos => Finset.sum_nonneg (fun i _ => mul_nonneg (by norm_num) (Law.mean_nonneg _ (fun θ => pos ⟨i,θ⟩)))

theorem high_size (H : Finset (Fin n)) : (highMass H).size=(H.card:ℝ)/96 := by
  change overHigh H (fun _ _ => 1)=_
  simpa only [mul_one] using overHigh_const H 1

abbrev Coord (α : Type*) := Finset α × α
variable {α : Type*} [DecidableEq α]

theorem cost_scale (f : Finset α → α → ℝ) (r : ℝ) (P : Finset α) (xs : List α) :
    cost (fun S i => r*f S i) P xs=r*cost f P xs := by
  induction xs generalizing P with
  | nil => simp [cost]
  | cons i xs ih => simp [cost,ih,mul_add]

def visits (P : Finset α) (xs : List α) : Mass (Coord α) where
  integrate :=
    { toFun := fun f => cost (fun S i => f (S,i)) P xs
      map_add' := fun f g => cost_add (fun S i => f (S,i)) (fun S i => g (S,i)) P xs
      map_smul' := fun c f => cost_scale (fun S i => f (S,i)) c P xs }
  positive := by
    intro f hf
    change 0 ≤ cost (fun S i => f (S,i)) P xs
    induction xs generalizing P with
    | nil => rfl
    | cons i xs ih => exact add_nonneg (hf _) (ih _)

theorem visits_size (P : Finset α) (xs : List α) : (visits P xs).size=xs.length := by
  change cost (fun _ _ => 1) P xs=_
  induction xs generalizing P with
  | nil => simp [cost]
  | cons i xs ih => simp [cost,ih,add_comm]

/-- A comparison may use the actual predecessor along the specified reading path. -/
theorem visits_mono {P : Finset α} {xs : List α} {f g : Coord α → ℝ}
    (path : Reads (fun S i => f (S,i)≤g (S,i)) P xs) : visits P xs f ≤ visits P xs g :=
  cost_mono path

end Order
end
end Frankl
#print axioms Frankl.Mass.expand
