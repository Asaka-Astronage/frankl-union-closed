import Fibres
open Research
namespace WP2
variable {R : Stats → Prop}

-- These assumptions must be checked by a separate mathematical development.
-- The computer never changes them into global axioms.
structure Inputs (R : Stats → Prop) : Prop where
  small : ∀ x, R x → eligible x → x.k ≤ 3 → 3*x.s < 2*x.N
  high : ∀ x, R x → eligible x → 11*x.b ≥ 10*x.N → 3*x.s < 2*x.N
  fibre : ∀ x, R x → eligible x → x.k = 4 → Nonempty (Decomposition x)

def lowPart (h : Inputs R) : Fragment (third R) :=
  ⟨fun x => x.k ≤ 3, fun x hx => h.small x hx.1 hx.2⟩
def highPart (h : Inputs R) : Fragment (third R) :=
  ⟨fun x => 11*x.b ≥ 10*x.N, fun x hx => h.high x hx.1 hx.2⟩
def fourPart (R : Stats → Prop) : Conditional (third R) (Inputs R) where
  region x := x.k = 4 ∧ 2*x.N < 3*x.b + padding x.N
  proof h x hx hr := by
    obtain ⟨d⟩ := h.fibre x hx.1 hx.2 hr.1
    apply Classical.byContradiction
    intro no
    exact Nat.not_le.mpr hr.2 (residueGap x d hx.2 no)

def book (h : Inputs R) : Book (third R) :=
  [lowPart h,highPart h,discharge _ (fourPart R) h]

def left (x : Stats) : Prop :=
  11*x.b < 10*x.N ∧ 4 ≤ x.k ∧ (x.k = 4 → 3*x.b + padding x.N ≤ 2*x.N)

theorem frontier (h : Inputs R) (x : Stats) :
    Pending (book h) x ↔ (third R).eligible x ∧ left x := by
  simp [Pending,book,Covered,lowPart,highPart,discharge,fourPart,left]
  omega

def active : Bucket → Bool
  | .four | .larger => true
  | _ => false

def plan (h : Inputs R) : Plan (book h) Bucket where
  bucket := bucket
  active := active
  safe x hx := by
    obtain ⟨_,hh,hk,_⟩ := (frontier h x).mp hx
    simp [active,bucket, Nat.not_le.mpr hh, show ¬ x.k ≤ 3 by omega]
    by_cases t : x.k = 4 <;> simp_all

theorem tasks (h : Inputs R) :
    Goal (third R) ↔ Goal ((plan h).task .four) ∧ Goal ((plan h).task .larger) := by
  rw [(plan h).dispatch keys everyKey]
  have e : (plan h).queue keys = [.four,.larger] := rfl
  simp [e]

-- A partial proof in a residual task can return to the parent only with its guard.
def returnPart {J : Job Stats} (B : Book J) {ι : Type} (P : Plan B ι) (i : ι)
    (p : Fragment (P.task i)) : Fragment J :=
  ⟨fun x => Pending B x ∧ P.bucket x = i ∧ p.region x,
   fun x _ hx => p.proof x ⟨hx.1,hx.2.1⟩ hx.2.2⟩

def weaken (e : Fragment (third R)) : Fragment (weaker R) := by
  refine transport e (fun _ hx _ => hx) ?_
  intro x hx _ h
  change 3*x.s < 2*x.N at h
  change 12500*x.s < 9339*x.N
  omega
end WP2
