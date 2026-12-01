module

public import Clock0905.TailData.PartTables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem partStage40 : (let b : Fin 123 := 40; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage41 : (let b : Fin 123 := 41; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage42 : (let b : Fin 123 := 42; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage43 : (let b : Fin 123 := 43; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage44 : (let b : Fin 123 := 44; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage45 : (let b : Fin 123 := 45; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage46 : (let b : Fin 123 := 46; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage47 : (let b : Fin 123 := 47; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel

end Frankl.Clock0905.Data
