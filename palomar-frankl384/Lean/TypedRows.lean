module

public import PrimalSlots
public import CertData.Registry
public import CertData.Rows

@[expose] public section

namespace Frankl.Certificate
open Finset
open Data
set_option maxRecDepth 1024

structure Entry where
  slot : Slot
  coeff : ℚ
  atom : Atom := .one
  deriving DecidableEq

def Entry.emit (e : Entry) : Term Atom := t e.slot.code e.coeff e.atom

noncomputable def Entry.readWith (lookup : Atom → ℕ → ℕ → ℚ) (z : Var → ℝ) (e : Entry) : ℝ := (e.coeff:ℝ)*tap z e.slot (lookup e.atom)

noncomputable def addEntries (f : Entry → ℝ) : List Entry → ℝ
  | [] => 0
  | e::es => f e+addEntries f es

noncomputable abbrev scoreWith (lookup : Atom → ℕ → ℕ → ℚ) (z : Var → ℝ) :=
  addEntries (Entry.readWith lookup z)

theorem addEntries_cons (f : Entry → ℝ) (e : Entry) (es : List Entry) :
    addEntries f (e::es)=f e+addEntries f es := rfl

theorem score_cons (lookup : Atom → ℕ → ℕ → ℚ) (z : Var → ℝ) (e : Entry) (es : List Entry) :
    scoreWith lookup z (e::es)=Entry.readWith lookup z e+scoreWith lookup z es :=
  addEntries_cons (Entry.readWith lookup z) e es

theorem score_correct (lookup : Atom → ℕ → ℕ → ℚ) (z : Var → ℝ) (es : List Entry) :
    linear z (column lookup ports (es.map Entry.emit))=scoreWith lookup z es := by
  induction es with
  | nil => exact eval_nil lookup z
  | cons e es ih =>
    rw [List.map_cons,score_cons]
    exact (eval_cons lookup z e.slot e.atom e.coeff _).trans (congrArg (fun a => Entry.readWith lookup z e+a) ih)

theorem score_append (lookup : Atom → ℕ → ℕ → ℚ) (z : Var → ℝ) (u v : List Entry) :
    scoreWith lookup z (u++v)=scoreWith lookup z u+scoreWith lookup z v := by
  induction u with
  | nil => simp [scoreWith,addEntries]
  | cons a u ih => simp only [List.cons_append,score_cons,ih,add_assoc]

def each {m : ℕ} (f : Fin m → List Entry) : List Entry := (List.finRange m).flatMap f

theorem score_each {m : ℕ} (lookup : Atom → ℕ → ℕ → ℚ) (z : Var → ℝ) (f : Fin m → List Entry) :
    scoreWith lookup z (each f)=∑ b,scoreWith lookup z (f b) := by
  have gen (xs : List (Fin m)) : scoreWith lookup z (xs.flatMap f)=(xs.map fun b => scoreWith lookup z (f b)).sum := by
    induction xs with
    | nil => rfl
    | cons a xs ih => simp only [List.flatMap_cons,List.map_cons,List.sum_cons,score_append,ih]
  rw [each,gen]
  rw [← List.sum_toFinset _ (List.nodup_finRange _),List.toFinset_finRange]

noncomputable abbrev score := scoreWith (value tables)

inductive Formula where
  | localW (b : B) (i : N) (j : Fin 4)
  | mass (b : Fin 3)
  | first (b : Fin 3)
  | second (b : Fin 3)
  | square (b : B) (k : ℕ)
  | marginal (s : S) (i : N)
  | equalMass (k : K)
  | equalFirst (k : K)
  | drift (s : S) (k : K) (t : Bool)
  | stop (s : S) (b : Fin 3) (u : ℚ)
  | phase (s : S) (k : K) (idx : ℕ) (u : ℚ)
  | finiteTan (s : S) (k : K) (idx : ℕ)
  | finiteG (b : B) (idx : ℕ)
  | blend
  | curve (k : ℕ)
  | entropy
  | meshV (k : ℕ)
  | spectral (k : ℕ)
  | tailOne (k : ℕ)
  | tailTwo (k : ℕ)
  deriving Inhabited

def highStage (s : S) : Fin 3 := if s=0 then 1 else 2

def rewardTerms (s : S) := each (fun k : K => [⟨.reward s k,1,.one⟩])
def profTerm (k : ℕ) (b : B) : List Entry := [⟨.directed b,-1,.meshUpper k b⟩]

def Formula.entries : Formula → List Entry
  | .localW b i j => [⟨.localW b i,1,.row b j⟩]
  | .mass b => [⟨.global 0,1,.one⟩,⟨.global b.castSucc,-1,.one⟩]
  | .first b => [⟨.directed 0,1,.x⟩,⟨.directed b.castSucc,-1,.x⟩]
  | .second b => [⟨.global 0,1,.xx⟩,⟨.global b.castSucc,-1,.xx⟩]
  | .square b k => [⟨.global b,-1,.square k⟩]
  | .marginal s i => [⟨.node s i,1,.one⟩,⟨.localW (highStage s).castSucc i,-1,.one⟩]
  | .equalMass k => [⟨.bin 1 k,1,.one⟩,⟨.bin 0 k,-1,.one⟩]
  | .equalFirst k => [⟨.bin 1 k,1,.x⟩,⟨.bin 0 k,-1,.x⟩]
  | .drift s k t => [⟨.bin s k,1,.drift k (if t then 1 else 0)⟩]
  | .stop s b u => ⟨.directed b.castSucc,1,.old u⟩ ::
      each (fun k : K => [⟨.bin s k,-1,.stop k u⟩])
  | .phase s k ix u => [⟨.bin s k,1,.phase ix u⟩,⟨.reward s k,-1,.one⟩]
  | .finiteTan s k ix => [⟨.bin s k,1,.finiteTan ix⟩,⟨.reward s k,-1,.one⟩]
  | .finiteG b ix => [⟨.global b,1,.finite ix⟩,⟨.gain b,-1,.one⟩]
  | .blend => [⟨.low 0,blendOne*2*s₀,.one⟩,⟨.low 1,-blendOne,.one⟩,⟨.low 2,-1,.one⟩]
  | .curve k => ⟨.low 1,1,.one⟩ :: each (fun b : B =>
      [⟨.global b,1,.productLo⟩,⟨.directed b,-2,.curveError k b⟩,⟨.directed b,-1,.width⟩])
  | .entropy => ⟨.low 0,1,.one⟩ :: each (fun b : B => [⟨.directed b,1,.lo⟩])
  | .meshV k => ⟨.low 2,1,.one⟩ :: each (fun b : B =>
      [⟨.gain b,1,.one⟩,⟨.directed b,1,.lo⟩,⟨.directed b,-1,.meshUpper k b⟩])
  | .spectral k => [⟨.low 0,blendSpec*2*s₀,.one⟩,⟨.low 1,-blendSpec,.one⟩] ++ each (fun b : B =>
      [⟨.global b,1,.spectral b⟩,⟨.directed b,1,.lo⟩,⟨.directed b,-1,.meshUpper k b⟩])
  | .tailOne k => [⟨.gain 3,1,.one⟩,⟨.low 2,1,.one⟩,⟨.low 0,-1,.one⟩] ++ rewardTerms 0 ++ rewardTerms 1 ++
      profTerm k 1 ++ profTerm k 2 ++ profTerm k 3
  | .tailTwo k => [⟨.gain 3,1,.one⟩,⟨.low 2,1,.one⟩,⟨.low 0,-1,.one⟩] ++ rewardTerms 2 ++
      profTerm k 2 ++ profTerm k 3

def Formula.isEq : Formula → Bool
  | .mass .. | .first .. | .second .. | .marginal .. | .equalMass .. | .equalFirst .. | .entropy => true
  | _ => false

def Formula.right : Formula → ℚ
  | .curve .. | .entropy | .meshV .. | .spectral .. => 1
  | _ => 0

def Formula.valid : Formula → Bool
  | .stop s b _ => decide (b.val < (if s=2 then 2 else 1))
  | .phase _ _ ix _ => decide (ix ∈ phaseIds)
  | .finiteTan _ _ ix => decide ((tanInfo ix).1∈finiteIds ∧ (tanInfo ix).2.length ≤ Grid.dim)
  | .finiteG _ ix => decide (ix ∈ finiteIds)
  | .curve k | .meshV k | .spectral k | .tailOne k | .tailTwo k => decide (k∈activeProfiles)
  | _ => true

/-- A total parser may propose any typed formula. The check below verifies on all
actual rows that it preserves the coefficients, row sense, and right side. -/
def parse : Tag → Formula
  | .row b i j => .localW (Fin.ofNat 4 b) (Fin.ofNat 141 i) (Fin.ofNat 4 j)
  | .same b 0 => .mass (Fin.ofNat 3 b)
  | .same b _ => .first (Fin.ofNat 3 b)
  | .same2 b => .second (Fin.ofNat 3 b)
  | .square b k => .square (Fin.ofNat 4 b) k
  | .gammaMarg j b i => .marginal (Fin.ofNat 3 (transport j b)) (Fin.ofNat 141 i)
  | .gammaEq _ _ k 0 => .equalMass (Fin.ofNat 23 k)
  | .gammaEq _ _ k _ => .equalFirst (Fin.ofNat 23 k)
  | .binDrift j k t => .drift (Fin.ofNat 3 (transport j j)) (Fin.ofNat 23 k) (t != 0)
  | .binStop j u => .stop (Fin.ofNat 3 (transport j j)) (Fin.ofNat 3 (j-1)) u
  | .tangent j b k ix u => .phase (Fin.ofNat 3 (transport j b)) (Fin.ofNat 23 k) ix u
  | .gammaFinite j b k ix => .finiteTan (Fin.ofNat 3 (transport j b)) (Fin.ofNat 23 k) ix
  | .finiteG ix => .finiteG (Fin.ofNat 4 (stageOf ix)) ix
  | .blend => .blend
  | .meshUcurve k => .curve k
  | .entropy => .entropy
  | .meshV k => .meshV k
  | .spectralBlend k => .spectral k
  | .tailBest k j => if j=1 then .tailOne k else .tailTwo k

def codingOK (r : Tag) : Bool := (parse r).valid && decide
  ((parse r).isEq=equality r ∧ (parse r).right=rhs r ∧ (parse r).entries.map Entry.emit=terms stageOf r)

end Frankl.Certificate
