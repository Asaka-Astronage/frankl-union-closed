module

public import CertData.Buckets
public import CertData.Tables

@[expose] public section

namespace Frankl.Certificate.Data
set_option maxRecDepth 32000
set_option maxHeartbeats 0

def amount (ps : List Port) : ℚ := (ps.map (fun p => p.factor * partialValue (value tables) p (bucket p.key))).sum
def wChunk (b i c : ℕ) : Bool := (List.range (min 8 (141-(i+8*c)))).all (fun d =>
  decide ((-4096:ℚ) ≤ amount (wPorts b i (i+8*c+d))))
def wTest (b i : ℕ) : Bool := (List.range ((141-i+7)/8)).all (wChunk b i)
def gammaTest (s k : ℕ) : Bool := (List.range 141).all (fun i =>
  decide ((-4096:ℚ) ≤ amount [⟨binKey s k,i,0,1⟩,⟨nodeKey s i,i,0,1⟩]))
def singletonTest (k : ℕ) : Bool := decide ((-4096:ℚ) ≤ amount [⟨k,0,0,1⟩])
theorem rewardSmall : (List.range 3).all (fun s => bins.all (fun k => singletonTest (rewardKey s k))) = true := by decide +kernel
theorem gainSmall : stages.all (fun b => singletonTest (gainKey b)) = true := by decide +kernel
theorem lowSmall : (List.range 3).all (fun t => singletonTest (lowKey t)) = true := by decide +kernel

end Frankl.Certificate.Data
