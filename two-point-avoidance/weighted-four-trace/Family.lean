import Trace
namespace Real4
open WP2
-- Rows (outside mask, trace mask). At 0 only (0,15) and optionally (0,0).
-- Outside bit 0 represents the pivot. Keys list exactly the nonzero occupied masks.
structure Family where
  keys : List Nat
  unique : keys.Nodup
  positive : ∀ a ∈ keys, a ≠ 0
  bottomEmpty : Bool
  cell : Nat → Trace
  bit : ∀ a ∈ keys, ∀ i, cell a i ≤ 1
  occupied : ∀ a ∈ keys, ∃ i, i < 16 ∧ cell a i = 1
  top : Nat
  present : top ∈ keys
  greatest : ∀ a ∈ keys, a ||| top = top

variable (F : Family)
def mem (a i : Nat) : Prop :=
  if a = 0 then i = 15 ∨ (i = 0 ∧ F.bottomEmpty = true)
  else a ∈ F.keys ∧ i < 16 ∧ F.cell a i = 1
def UC := ∀ a i b j, mem F a i → mem F b j → mem F (a ||| b) (i ||| j)
def tr (a i : Nat) := if i < 16 then F.cell a i else 0
theorem atKey {a : Nat} (ha : a ∈ F.keys) (i : Nat) :
    mem F a i ↔ tr F a i = 1 := by
  simp [mem,F.positive a ha,ha,tr]
  split <;> simp_all <;> omega
theorem localClosed (u : UC F) {a : Nat} (ha : a ∈ F.keys) : Closed (tr F a) := by
  constructor
  · intro i
    unfold tr
    split
    · exact F.bit a ha i
    · decide
  · obtain ⟨i,hi,he⟩ := F.occupied a ha
    have hh : i ||| 15 = 15 := (show ∀ j : Fin 16, j.val ||| 15 = 15 by decide) ⟨i,hi⟩
    have m := u a i 0 15 ((atKey F ha _).mpr (by simp [tr,hi,he])) (by simp [mem])
    rw [Nat.or_zero,hh] at m
    exact (atKey F ha _).mp m
  · intro i j hi hj
    have m := u a i a j ((atKey F ha _).mpr hi) ((atKey F ha _).mpr hj)
    rw [Nat.or_self] at m
    exact (atKey F ha _).mp m

def size (f : Trace) := f 0 + single f + pair f + triple f + f 15
def bottom := 1 + F.bottomEmpty.toNat
def N := ((F.keys.map fun a => size (tr F a)).sum) + bottom F
def upper := (F.keys.filter fun a => a.testBit 0)
def b := ((upper F).map fun a => size (tr F a)).sum
def expand (xs : List Nat) := xs.flatMap fun a => if a.testBit 0 then [a] else [a,a,a]
def total (xs : List Nat) (g : Nat → Nat) := (xs.map g).sum
theorem accounting (xs : List Nat) (g : Nat → Nat) :
    total (expand xs) g + 2 * total (xs.filter fun a => a.testBit 0) g = 3 * total xs g := by
  induction xs with
  | nil => simp [total,expand]
  | cons a xs ih =>
    unfold total expand at *
    cases he : a.testBit 0 <;> simp only [List.flatMap_cons,List.filter_cons,he,Bool.false_eq_true,ite_false,ite_true,List.map_append,List.sum_append,List.map_cons,List.map_nil,List.sum_cons,List.sum_nil] <;> omega

def W := expand F.keys
theorem key {a : Nat} : a ∈ W F ↔ a ∈ F.keys := by
  simp only [W,expand,List.mem_flatMap]
  constructor
  · rintro ⟨j,h,m⟩
    split at m <;> simp at m <;> subst j <;> assumption
  · intro h
    exact ⟨a,h,by split <;> simp⟩
noncomputable def profile (u : UC F) (a : Nat) : Profile := by
  classical
  exact if h : a ∈ F.keys then prof _ (localClosed F u h) else tight
def score (g : Trace → Nat) := total (W F) (fun a => g (tr F a)) + 3
def Bound (m : Nat) := score F hit1 ≤ m ∧ score F hit2 ≤ m ∧ score F hit4 ≤ m ∧ score F hit8 ≤ m
variable (u : UC F)
theorem totals (xs : List Nat) (sub : ∀ a ∈ xs, a ∈ F.keys) :
    mass (xs.map (profile F u)) = total xs (fun a => size (tr F a)) ∧
    incidence (xs.map (profile F u)) =
    total xs (fun a => hit1 (tr F a)) + total xs (fun a => hit2 (tr F a)) +
    total xs (fun a => hit4 (tr F a)) + total xs (fun a => hit8 (tr F a)) := by
  induction xs with
  | nil => simp [mass,incidence,total]
  | cons a xs ih =>
    have ha := sub a (by simp)
    obtain ⟨hm,hi⟩ := ih (fun j hj => sub j (by simp [hj]))
    have hc := localClosed F u ha
    have hp : profile F u a = prof _ hc := by simp [profile,ha]
    have hr : rows (profile F u a) = size (tr F a) := by
      rw [hp]; simp [size,rows,prof,hc.full]
    have hh : hits (profile F u a) = hit1 (tr F a) + hit2 (tr F a) + hit4 (tr F a) + hit8 (tr F a) :=
      hp ▸ countHits hc
    unfold mass incidence total at *
    simp only [List.map_cons,List.sum_cons,hr,hh]
    omega
noncomputable def decomp (x : Stats) (n : x.N = N F) (c : x.b = b F) (m : Bound F x.m)
    (closed : UC F) : Decomposition x where
  rest := (W F).map (profile F closed)
  bottomSize := bottom F
  bottomBound := by unfold bottom; cases F.bottomEmpty <;> decide
  total := by
    rw [n,c,(totals F closed (W F) (fun _ => (key F).mp)).1]
    have h := accounting F.keys (fun a => size (tr F a))
    unfold W b upper N total at *
    omega
  partners := by
    rw [(totals F closed (W F) (fun _ => (key F).mp)).2]
    unfold Bound score at m
    omega
end Real4
