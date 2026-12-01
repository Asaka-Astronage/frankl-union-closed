module

public import Clock0905.TailData.PartTables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem partStage88 : (let b : Fin 123 := 88; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage89 : (let b : Fin 123 := 89; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage90 : (let b : Fin 123 := 90; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage91 : (let b : Fin 123 := 91; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage92 : (let b : Fin 123 := 92; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage93 : (let b : Fin 123 := 93; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage94 : (let b : Fin 123 := 94; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage95 : (let b : Fin 123 := 95; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel

end Frankl.Clock0905.Data
