module

public import CertificateCore
public import GridKernel

@[expose] public section

namespace Frankl.Certificate
open Frankl.Grid

inductive Var where
  | w (stage : Fin 4) (left right : Fin 141)
  | gamma (transport : Fin 3) (bin : Fin 23) (node : Fin 141)
  | reward (transport : Fin 3) (bin : Fin 23)
  | g (stage : Fin 4)
  | low (index : Fin 3)
  deriving DecidableEq, Fintype

/-- The three transports are (1,1), (1,2), and (2,2), in this order. -/
def transport (j b : ℕ) := if j = 2 then 2 else b-1

def globalKey (b : ℕ) := b
def directedKey (b : ℕ) := 4+b
def localKey (b i : ℕ) := 8+141*b+i
def binKey (s k : ℕ) := 572+23*s+k
def nodeKey (s i : ℕ) := 641+141*s+i
def rewardKey (s k : ℕ) := 1064+23*s+k
def gainKey (b : ℕ) := 1133+b
def lowKey (t : ℕ) := 1137+t

def wPorts (b i j : ℕ) : List Port :=
  [⟨globalKey b,i,j,1⟩, ⟨directedKey b,i,j,1/2⟩, ⟨directedKey b,j,i,1/2⟩,
   ⟨localKey b i,j,i,1/2⟩, ⟨localKey b j,i,j,1/2⟩]

def ports : Var → List Port
  | .w b i j => wPorts b (min (i:ℕ) j) (max (i:ℕ) j)
  | .gamma s k n => [⟨binKey s k,n,0,1⟩,⟨nodeKey s n,n,0,1⟩]
  | .reward s k => [⟨rewardKey s k,0,0,1⟩]
  | .g b => [⟨gainKey b,0,0,1⟩]
  | .low t => [⟨lowKey t,0,0,1⟩]

structure Point where
  x : ℕ
  lo : ℕ
  hi : ℕ
  upper : ℕ
  deriving Inhabited, DecidableEq

abbrev entScale : ℕ := 10^18
def Point.xQ (n : Point) : ℚ := n.x/(unit:ℚ)
def Point.loQ (n : Point) : ℚ := n.lo/(entScale:ℚ)
def Point.hiQ (n : Point) : ℚ := n.hi/(entScale:ℚ)
def Point.upQ (n : Point) : ℚ := n.upper/(entScale:ℚ)

structure Tables where
  point : ℕ → Point
  productLo : ℕ → ℕ → ℚ
  height : ℕ → ℕ → ℕ → ℚ
  edge : ℕ → ℚ
  square : ℕ → ℕ → ℚ
  finite : ℕ → ℕ → Node
  phase : ℕ → ℕ → Node
  spectral : ℕ → ℕ → Node
  finiteStage : ℕ → ℕ
  tangent : ℕ → ℕ × List ℤ

def alphaRatio (xp ym : ℚ) := ym*(1-xp)/(1-xp*ym)
def hinge (u x : ℚ) := max 0 (x-u)
def eta (u l r : ℚ) := (u-l)*(r-u)/(r-l)
def beforeHinge (x : ℕ → ℚ) (u : ℚ) (i : ℕ) : ℚ :=
  let l := x (i-1); let v := x i; let r := x (min (i+1) 140)
  hinge u v - (if l<u ∧ u<v then eta u l v else if v<u ∧ u<r then eta u v r else 0)

def chord (u l r x : ℚ) : ℚ :=
  if u ≤ l then x-u else if u < r then (x-l)*(r-u)/(r-l) else 0

inductive Atom where
  | one | x | xx | lo | width | productLo
  | row (stage t : ℕ)
  | square (idx : ℕ)
  | drift (bin t : ℕ)
  | old (cut : ℚ)
  | stop (bin : ℕ) (cut : ℚ)
  | phase (idx : ℕ) (center : ℚ)
  | finiteTan (idx : ℕ)
  | finite (idx : ℕ)
  | spectral (stage : ℕ)
  | curveError (profile stage : ℕ)
  | meshUpper (profile stage : ℕ)
  deriving DecidableEq, Inhabited, Repr

def s₀ : ℚ := 615538/10^6
def highMin : ℚ := 38/100
def midMin : ℚ := 9/100
def inputMax : ℚ := 693148/10^6
def blendOne : ℚ := 162137904262246890000/34355249986801599241
def blendSpec : ℚ := 216214782788989690000/43435615152512688561

def value (T : Tables) (a : Atom) (i j : ℕ) : ℚ :=
  let n := T.point i; let m := T.point j
  match a with
  | .one => 1
  | .x => n.xQ
  | .xx => n.xQ*m.xQ
  | .lo => n.loQ
  | .width => n.hiQ-n.loQ
  | .productLo => T.productLo i j
  | .row b t => match t with
    | 0 => s₀-n.xQ
    | 1 => n.xQ-1
    | 2 => (if b<3 then highMin else midMin)-n.upQ
    | _ => n.loQ-(if b<3 then inputMax else highMin)
  | .square k => T.square k i*T.square k j
  | .drift k t => if t=0 then T.edge k-n.xQ else n.xQ-T.edge (k+1)
  | .old u => beforeHinge (fun t => (T.point t).xQ) u i
  | .stop k u => chord u (T.edge k) (T.edge (k+1)) n.xQ
  | .phase k t => 2*t*fQ (T.phase k i)-t^2
  | .finiteTan k =>
    let (idx,d) := T.tangent k
    let a := T.finite idx i
    2*cQ a-distZ a.v d/(unit:ℚ)^2
  | .finite k => finiteValue (T.finite k i) (T.finite k j)
  | .spectral b => finiteValue (T.spectral b i) (T.spectral b j) +
      (1-53/100)*halfDist (T.spectral b i).w (T.spectral b j).w
  | .curveError k b =>
    let xp := (T.point (min (i+1) 140)).xQ
    let ym := (T.point (j-1)).xQ
    max 0 (1/2-alphaRatio xp ym)*(T.height k b i)^2
  | .meshUpper k b => n.hiQ+(T.height k b i)^2

inductive Tag where
  | row (b i t : ℕ)
  | same (b t : ℕ)
  | same2 (b : ℕ)
  | square (b idx : ℕ)
  | gammaMarg (j b i : ℕ)
  | gammaEq (j b k t : ℕ)
  | binDrift (j k t : ℕ)
  | binStop (j : ℕ) (u : ℚ)
  | tangent (j b k idx : ℕ) (center : ℚ)
  | gammaFinite (j b k idx : ℕ)
  | finiteG (idx : ℕ)
  | blend
  | meshUcurve (k : ℕ)
  | entropy
  | meshV (k : ℕ)
  | spectralBlend (k : ℕ)
  | tailBest (k j : ℕ)
  deriving DecidableEq, Repr, Inhabited

abbrev t (k : ℕ) (q : ℚ) (a : Atom := .one) : Term Atom := ⟨k,q,a⟩
abbrev stages := List.range 4
abbrev bins := List.range 23

def equality : Tag → Bool
  | .same .. | .same2 .. | .gammaMarg .. | .gammaEq .. | .entropy => true
  | _ => false

def rhs : Tag → ℚ
  | .meshUcurve .. | .entropy | .meshV .. | .spectralBlend .. => 1
  | _ => 0

/-- Emission of an unweighted row. A directed port already averages its two orientations. -/
def terms (stageOf : ℕ → ℕ) : Tag → List (Term Atom)
  | .row b i a => [t (localKey b i) 1 (.row b a)]
  | .same b a =>
    if a=0 then [t (globalKey 0) 1,t (globalKey b) (-1)]
    else [t (directedKey 0) 1 .x,t (directedKey b) (-1) .x]
  | .same2 b => [t (globalKey 0) 1 .xx,t (globalKey b) (-1) .xx]
  | .square b k => [t (globalKey b) (-1) (.square k)]
  | .gammaMarg j b i => [t (nodeKey (transport j b) i) 1,t (localKey b i) (-1)]
  | .gammaEq j b k a =>
    let v := if a=0 then Atom.one else Atom.x
    [t (binKey (transport j b) k) 1 v,t (binKey (transport j j) k) (-1) v]
  | .binDrift j k a => [t (binKey (transport j j) k) 1 (.drift k a)]
  | .binStop j u =>
    t (directedKey (j-1)) 1 (.old u) :: bins.map (fun k => t (binKey (transport j j) k) (-1) (.stop k u))
  | .tangent j b k ix a => [t (binKey (transport j b) k) 1 (.phase ix a),t (rewardKey (transport j b) k) (-1)]
  | .gammaFinite j b k ix => [t (binKey (transport j b) k) 1 (.finiteTan ix),t (rewardKey (transport j b) k) (-1)]
  | .finiteG ix => [t (globalKey (stageOf ix)) 1 (.finite ix),t (gainKey (stageOf ix)) (-1)]
  | .blend => [t (lowKey 0) (blendOne*2*s₀),t (lowKey 1) (-blendOne),t (lowKey 2) (-1)]
  | .meshUcurve k => t (lowKey 1) 1 :: stages.flatMap (fun b =>
      [t (globalKey b) 1 .productLo,t (directedKey b) (-2) (.curveError k b),
       t (directedKey b) (-1) .width])
  | .entropy => t (lowKey 0) 1 :: stages.map (fun b => t (directedKey b) 1 .lo)
  | .meshV k => t (lowKey 2) 1 :: stages.flatMap (fun b =>
      [t (gainKey b) 1,t (directedKey b) 1 .lo,t (directedKey b) (-1) (.meshUpper k b)])
  | .spectralBlend k => [t (lowKey 0) (blendSpec*2*s₀),t (lowKey 1) (-blendSpec)] ++ stages.flatMap (fun b =>
      [t (globalKey b) 1 (.spectral b),t (directedKey b) 1 .lo,t (directedKey b) (-1) (.meshUpper k b)])
  | .tailBest k j => [t (gainKey 3) 1,t (lowKey 2) 1,t (lowKey 0) (-1)] ++
      ((List.range 3).filter (fun b => j ≤ b)).flatMap (fun b =>
        bins.map (fun u => t (rewardKey (transport j b) u) 1)) ++
      (stages.filter (fun b => j ≤ b)).map (fun b => t (directedKey b) (-1) (.meshUpper k b))

def rowOf (stageOf : ℕ → ℕ) (r : Tag × ℤ) : Row Atom :=
  ⟨equality r.1,r.2,rhs r.1,terms stageOf r.1⟩

end Frankl.Certificate
