module

public import Mathlib.Tactic
public import Mathlib.Data.Nat.Bitwise

@[expose] public section

/-! Parallel integer comparisons of 141 node values. Each signed coefficient fits below
the guard bit. A single integer bit mask checks the sign of every coefficient. -/
namespace Frankl.Packed
open Finset
set_option maxRecDepth 8000
abbrev N := Fin 141
abbrev radix : ℕ := 2^128
abbrev half : ℕ := 2^127
def encode {m : ℕ} (f : Fin m → ℤ) : ℤ := ∑ i, f i*(radix:ℤ)^i.val

def digit (n i : ℕ) : ℕ := (n >>> (128*i)) % radix

private theorem digit_encode {m : ℕ} (f : Fin m → ℕ) (h : ∀ i, f i<radix) (i : Fin m) :
    digit (∑ j, f j*radix^j.val) i=f i := by
  induction m with
  | zero => exact i.elim0
  | succ m ih =>
    rw [Fin.sum_univ_succ]
    have eq : (∑ j : Fin m, f j.succ*radix^j.succ.val) =
        radix*(∑ j : Fin m, f j.succ*radix^j.val) := by
      rw [Finset.mul_sum]; apply Finset.sum_congr rfl
      intro j _; rw [Fin.val_succ,pow_succ]; ring
    rw [eq]; simp only [Fin.val_zero,pow_zero,mul_one]
    induction i using Fin.cases with
    | zero => simp [digit,Nat.mod_eq_of_lt (h 0)]
    | succ i =>
      specialize ih (fun j => f j.succ) (fun j => h j.succ) i
      unfold digit at *
      simp only [Nat.shiftRight_eq_div_pow,Fin.val_succ] at *
      rw [show 128*(i.val+1)=128+128*i.val by omega,pow_add,← Nat.div_div_eq_div_mul]
      rw [Nat.add_mul_div_left _ _ (by decide : 0 < radix),Nat.div_eq_of_lt (h 0),zero_add]
      exact ih

def ones : ℤ := ((radix:ℤ)^141-1)/(radix-1:ℤ)
theorem ones_encode : ones=encode (fun _ : N => 1) := by
  unfold encode ones
  simp only [one_mul,Fin.sum_univ_eq_sum_range]
  have h := geom_sum_mul (x:=(radix:ℤ)) 141
  rw [← h,Int.mul_ediv_cancel _ (by decide : (radix:ℤ)-1≠0)]

structure Code where
  total : ℤ
  bound : ℕ
  deriving Inhabited

structure Represents (a : Code) (f : N → ℤ) : Prop where
  total : a.total=encode f
  bound : ∀ i, |f i| ≤ (a.bound:ℤ)

def fixed (x : ℤ) : Code := ⟨x*ones,x.natAbs⟩
def add (a b : Code) : Code := ⟨a.total+b.total,a.bound+b.bound⟩
def scale (k : ℤ) (a : Code) : Code := ⟨k*a.total,k.natAbs*a.bound⟩

theorem rep_fixed (x : ℤ) : Represents (fixed x) (fun _ => x) := by
  constructor
  · simp [fixed,ones_encode,encode,mul_sum]
  · simp [fixed,Int.natCast_natAbs]

theorem Represents.add {a b : Code} {f g} (ha : Represents a f) (hb : Represents b g) :
    Represents (add a b) (fun i => f i+g i) := by
  constructor
  · simp [Packed.add,ha.total,hb.total,encode,add_mul,sum_add_distrib]
  · intro i; exact (abs_add_le ..).trans (by simpa [Packed.add] using add_le_add (ha.bound i) (hb.bound i))

theorem Represents.scale {a : Code} {f} (ha : Represents a f) (k : ℤ) :
    Represents (scale k a) (fun i => k*f i) := by
  constructor
  · simp [Packed.scale,ha.total,encode,Finset.mul_sum,mul_assoc]
  · intro i; simpa [Packed.scale,Int.natCast_natAbs,abs_mul] using
      mul_le_mul_of_nonneg_left (ha.bound i) (abs_nonneg k)

def mask : ℕ := (half*ones).toNat
def nonneg (a : Code) : Bool :=
  decide (a.bound<half) && decide (((a.total + half*ones).toNat &&& mask) = mask)

private theorem lift_digits (f : N → ℤ) (h₀ : ∀ i, 0≤f i) :
    (encode f).toNat=∑ i,(f i).toNat*radix^i.val := by
  have pos : 0≤encode f := Finset.sum_nonneg fun i _ => mul_nonneg (h₀ i) (by positivity)
  apply Int.ofNat_inj.mp
  simp only [Int.toNat_of_nonneg pos,Nat.cast_sum,Nat.cast_mul,Nat.cast_pow,Int.toNat_of_nonneg (h₀ _)]
  rfl

theorem sign_of_mask {a : Code} {f : N → ℤ} (rep : Represents a f) (pass : nonneg a=true) :
    ∀ i, 0≤f i := by
  simp only [nonneg,Bool.and_eq_true,decide_eq_true_eq] at pass
  obtain ⟨hb,hm⟩ := pass
  have bound := hb
  have masked := hm
  have repH := rep_fixed (half:ℤ)
  have combined := rep.add repH
  let g := fun i => f i+(half:ℤ)
  have both (i : N) : 0 ≤ g i ∧ g i < (radix:ℤ) := by
    obtain ⟨l,u⟩ := abs_le.mp (rep.bound i)
    dsimp [g]; change a.bound<2^127 at bound; norm_num [radix,half] at bound ⊢; omega
  have val (i : N) : digit (a.total+half*ones).toNat i=(g i).toNat := by
    change digit (add a (fixed half)).total.toNat i=_
    rw [combined.total,lift_digits _ (fun t => (both t).1)]
    apply digit_encode
    intro j; exact_mod_cast (show ((g j).toNat:ℤ)<radix by rw [Int.toNat_of_nonneg (both j).1]; exact (both j).2)
  have hmask (i : N) : digit mask i=half := by
    unfold mask; change digit (fixed half).total.toNat i=_
    rw [repH.total,lift_digits _ (fun _ => by positivity)]
    exact digit_encode (fun _ : N => half) (fun _ => by decide) _
  have bit (v : ℕ) (i : N) : (digit v i).testBit 127 = v.testBit (128*i.val+127) := by
    unfold digit radix
    rw [Nat.testBit_mod_two_pow,Nat.testBit_shiftRight]; simp
  intro i
  have t := congrArg (fun k : ℕ => k.testBit (128*i.val+127)) masked
  have onbit : mask.testBit (128*i.val+127)=true := by rw [← bit,hmask]; decide
  simp only [Nat.testBit_and,onbit,Bool.and_true] at t
  rw [← bit,val] at t
  by_contra! neg
  have lt : (g i).toNat<2^127 := by
    have pos := (both i).1
    apply (Int.ofNat_lt).mp
    rw [Int.toNat_of_nonneg pos]; dsimp [g]; simp only [g] at pos; norm_num [half] at pos ⊢; omega
  simp [Nat.testBit_eq_false_of_lt lt] at t

private theorem reconstruct (m v : ℕ) (small : v < radix^m) :
    ∑ i : Fin m, digit v i * radix^i.val = v := by
  induction m generalizing v with
  | zero => simp_all
  | succ m ih =>
    rw [Fin.sum_univ_succ]
    have eq (i : Fin m) : digit v i.succ = digit (v/radix) i := by
      simp only [digit,Nat.shiftRight_eq_div_pow,Fin.val_succ]
      rw [show 128*(i.val+1)=128+128*i.val by omega,pow_add,← Nat.div_div_eq_div_mul]
    have tail : (∑ j : Fin m, digit v j.succ*radix^j.succ.val) =
        (∑ j : Fin m, digit (v/radix) j*radix^j.val)*radix := by
      rw [Finset.sum_mul]
      apply Finset.sum_congr rfl
      intro i _; rw [eq,Fin.val_succ,pow_succ]; ring
    rw [tail,ih]
    · simpa [digit,mul_comm] using Nat.mod_add_div v radix
    · apply (Nat.div_lt_iff_lt_mul (by decide : 0<radix)).mpr
      simpa [pow_succ] using small

structure Table where
  data : ℕ
  bias : ℕ
  bound : ℕ
  deriving Inhabited

def Table.get (v : Table) (i : N) : ℤ := (digit v.data i : ℤ)-v.bias
def Table.code (v : Table) : Code := ⟨(v.data:ℤ)-(v.bias:ℤ)*ones,v.bound⟩
def Table.valid (v : Table) : Bool :=
  decide (v.data < radix^141) && (List.range 141).all (fun i => decide (|(digit v.data i:ℤ)-v.bias| ≤ v.bound))

theorem Table.rep {v : Table} (ok : v.valid = true) : Represents v.code v.get := by
  simp only [Table.valid,Bool.and_eq_true,decide_eq_true_eq] at ok
  constructor
  · unfold Table.code Table.get encode
    simp only [sub_mul,Finset.sum_sub_distrib, mul_assoc,← Finset.mul_sum]
    have eq := congrArg ((↑) : ℕ → ℤ) (reconstruct 141 v.data ok.1)
    simp only [Nat.cast_sum,Nat.cast_mul,Nat.cast_pow] at eq
    rw [ones_encode]
    simp only [encode,one_mul]
    apply congrArg (fun z : ℤ => z - (v.bias:ℤ)*∑ i : N, (radix:ℤ)^i.val)
    simpa only [radix,Nat.cast_pow] using eq.symm
  · intro i
    exact of_decide_eq_true (List.all_eq_true.mp ok.2 i (List.mem_range.mpr i.isLt))

def sub (a b : Code) := add a (scale (-1) b)
theorem Represents.sub {a b : Code} {f g} (ha : Represents a f) (hb : Represents b g) :
    Represents (sub a b) (fun i => f i-g i) := by
  simpa [Packed.sub,sub_eq_add_neg] using ha.add (hb.scale (-1))

theorem le_of_pass {a b : Code} {f g} (ha : Represents a f) (hb : Represents b g)
    (ok : nonneg (sub b a)=true) (i : N) : f i≤g i :=
  sub_nonneg.mp (sign_of_mask (hb.sub ha) ok i)

end Frankl.Packed
