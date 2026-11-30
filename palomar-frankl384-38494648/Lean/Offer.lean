module

public import SupportCheck
public import NodeVector

@[expose] public section

namespace Frankl.Compact
open GridRounding Reduction History
noncomputable section

structure Offer where
  base : Candidate
  bonus : Vec
  support : TailSupport (val base.tab) bonus.real

def Offer.withFaces (d : Candidate) (c : Packed.Table) (ok : c.valid=true) (fs : List Face)
    (pass : facesOK d.tab c 0 fs=true) : Offer :=
  ⟨d,Vec.table c ok,supports pass⟩

def Offer.plain (d : Candidate) : Offer where
  base := d
  bonus := Vec.const 0
  support := by
    constructor
    intro t
    refine ⟨0,0,?_,?_,?_⟩
    · simp [Vec.real,Vec.const]
    · simp [Vec.real,Vec.const]
    · intro Q; simpa using d.good Q

def Offer.baseV (o : Offer) := Vec.table o.base.tab o.base.valid

end
end Frankl.Compact
