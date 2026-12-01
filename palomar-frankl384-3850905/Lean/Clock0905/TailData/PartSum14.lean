module

public import Clock0905.TailData.PartTables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem partStage112 : (let b : Fin 123 := 112; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage113 : (let b : Fin 123 := 113; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage114 : (let b : Fin 123 := 114; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage115 : (let b : Fin 123 := 115; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage116 : (let b : Fin 123 := 116; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage117 : (let b : Fin 123 := 117; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage118 : (let b : Fin 123 := 118; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage119 : (let b : Fin 123 := 119; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel

end Frankl.Clock0905.Data
