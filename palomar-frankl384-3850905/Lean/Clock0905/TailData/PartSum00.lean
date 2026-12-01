module

public import Clock0905.TailData.PartTables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem partStage0 : (let b : Fin 123 := 0; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage1 : (let b : Fin 123 := 1; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage2 : (let b : Fin 123 := 2; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage3 : (let b : Fin 123 := 3; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage4 : (let b : Fin 123 := 4; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage5 : (let b : Fin 123 := 5; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage6 : (let b : Fin 123 := 6; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage7 : (let b : Fin 123 := 7; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel

end Frankl.Clock0905.Data
