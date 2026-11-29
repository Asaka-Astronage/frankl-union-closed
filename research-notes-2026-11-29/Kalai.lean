import Mathlib.Data.Finset.Basic
import Std.Data.HashSet

namespace KalaiCounterexample

def lower : List Nat :=
  (List.range 7).flatMap fun i =>
    (List.range 1024).filterMap fun b =>
      if i = 6 then some (63 + 64*b)
      else if (List.range 10).all (fun j => j % 6 != i || !b.testBit j)
        then some (63 - 2^i + 64*b)
        else none

def upper : List Nat :=
  (List.range 4).flatMap fun j =>
    (List.range 64).filterMap fun w =>
      if j = 3 || (!w.testBit j && !w.testBit (j+3)) ||
        ((BitVec.ofNat 6 w).cpop.toNat ≥ 5) then
        some (w + 64*1023 + 65536*(if j = 3 then 7 else 7-2^j) + 524288*31)
      else none

def family := lower ++ upper

def checkUnion : Bool := Id.run do
  let dict := Std.HashSet.ofList family
  let a := family.toArray
  return a.all fun x => a.all fun y => dict.contains (x ||| y)

def atLeast17 (x : Nat) : Bool := (BitVec.ofNat 24 x).cpop.toNat ≥ 17

def loses (f : List Nat) (i : Nat) : Bool :=
  2 * (f.filter (fun x => x.testBit i)).length < f.length

theorem verified :
    family.length = 3205 ∧ (Std.HashSet.ofList family).size = 3205 ∧
    (family.all (fun x => x < 2^24)) = true ∧ family.contains (2^24-1) = true ∧
    checkUnion = true ∧ (family.filter atLeast17).length = 133 ∧
    ((List.range 24).all (fun i => loses family i || loses (family.filter atLeast17) i)) = true := by
  native_decide

#print axioms verified
end KalaiCounterexample
