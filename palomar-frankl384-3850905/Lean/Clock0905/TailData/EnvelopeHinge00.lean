module

public import Clock0905.Envelope

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def HingeLo0 : IntTable := ⟨⟨0x0,0,0⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeLo0Ok : ∀ i : Fin 233, roundedQ HingeLo0 i ≤ (hingeTable 0) i := by decide +kernel
def HingeHi0 : IntTable := ⟨⟨0x0,0,0⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeHi0Ok : ∀ i : Fin 233, (hingeTable 0) i ≤ roundedQ HingeHi0 i := by decide +kernel
def HingeLo1 : IntTable := ⟨⟨0x38d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeLo1Ok : ∀ i : Fin 233, roundedQ HingeLo1 i ≤ (hingeTable 1) i := by decide +kernel
def HingeHi1 : IntTable := ⟨⟨0x38d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeHi1Ok : ∀ i : Fin 233, (hingeTable 1) i ≤ roundedQ HingeHi1 i := by decide +kernel
def HingeLo2 : IntTable := ⟨⟨0x3328b944c4000000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeLo2Ok : ∀ i : Fin 233, roundedQ HingeLo2 i ≤ (hingeTable 2) i := by decide +kernel
def HingeHi2 : IntTable := ⟨⟨0x3328b944c4000000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeHi2Ok : ∀ i : Fin 233, (hingeTable 2) i ≤ roundedQ HingeHi2 i := by decide +kernel
def HingeLo3 : IntTable := ⟨⟨0x3328b944c40000000000000000000000384665653e000000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeLo3Ok : ∀ i : Fin 233, roundedQ HingeLo3 i ≤ (hingeTable 3) i := by decide +kernel
def HingeHi3 : IntTable := ⟨⟨0x3328b944c40000000000000000000000384665653e000000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeHi3Ok : ∀ i : Fin 233, (hingeTable 3) i ≤ roundedQ HingeHi3 i := by decide +kernel
def HingeLo4 : IntTable := ⟨⟨0x2d79883d20000000000000000000000037b4e07e14000000000000000000000038bacfb7c6000000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeLo4Ok : ∀ i : Fin 233, roundedQ HingeLo4 i ≤ (hingeTable 4) i := by decide +kernel
def HingeHi4 : IntTable := ⟨⟨0x2d79883d20000000000000000000000037b4e07e14000000000000000000000038bacfb7c6000000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeHi4Ok : ∀ i : Fin 233, (hingeTable 4) i ≤ roundedQ HingeHi4 i := by decide +kernel
def HingeLo5 : IntTable := ⟨⟨0x1c6bf5263400000000000000000000003328b944c40000000000000000000000384665653e000000000000000000000038c95d0217000000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeLo5Ok : ∀ i : Fin 233, roundedQ HingeLo5 i ≤ (hingeTable 5) i := by decide +kernel
def HingeHi5 : IntTable := ⟨⟨0x1c6bf5263400000000000000000000003328b944c40000000000000000000000384665653e000000000000000000000038c95d0217000000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeHi5Ok : ∀ i : Fin 233, (hingeTable 5) i ≤ roundedQ HingeHi5 i := by decide +kernel
def HingeLo6 : IntTable := ⟨⟨0x1c6bf5263400000000000000000000002aa1efb94e0000000000000000000000360051c8960000000000000000000000388f27d8d3000000000000000000000038d0a3a73f800000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeLo6Ok : ∀ i : Fin 233, roundedQ HingeLo6 i ≤ (hingeTable 6) i := by decide +kernel
def HingeHi6 : IntTable := ⟨⟨0x1c6bf5263400000000000000000000002aa1efb94e0000000000000000000000360051c8960000000000000000000000388f27d8d3000000000000000000000038d0a3a73f800000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeHi6Ok : ∀ i : Fin 233, (hingeTable 6) i ≤ roundedQ HingeHi6 i := by decide +kernel
def HingeLo7 : IntTable := ⟨⟨0x1c6bf5263400000000000000000000002aa1efb94e000000000000000000000031bced02db0000000000000000000000376c1e0a7f000000000000000000000038b389129d800000000000000000000038d446f9d3c00000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeLo7Ok : ∀ i : Fin 233, roundedQ HingeLo7 i ≤ (hingeTable 7) i := by decide +kernel
def HingeHi7 : IntTable := ⟨⟨0x1c6bf5263400000000000000000000002aa1efb94e000000000000000000000031bced02db0000000000000000000000376c1e0a7f000000000000000000000038b389129d800000000000000000000038d446f9d3c00000000000000000000038d7ea4c68000,0,1000000000000000⟩,⟨0x0,0,0⟩,by decide +kernel,by decide +kernel⟩
theorem HingeHi7Ok : ∀ i : Fin 233, (hingeTable 7) i ≤ roundedQ HingeHi7 i := by decide +kernel

end Frankl.Clock0905.Data
