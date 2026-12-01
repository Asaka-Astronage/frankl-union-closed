module

public import Clock0905.TailData.PartTables

@[expose] public section

namespace Frankl.Clock0905.Data
open Frankl.Clock0905
set_option maxRecDepth 16000
set_option maxHeartbeats 0

theorem partStage8 : (let b : Fin 123 := 8; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage9 : (let b : Fin 123 := 9; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage10 : (let b : Fin 123 := 10; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage11 : (let b : Fin 123 := 11; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage12 : (let b : Fin 123 := 12; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage13 : (let b : Fin 123 := 13; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage14 : (let b : Fin 123 := 14; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel
theorem partStage15 : (let b : Fin 123 := 15; WideVector.below (WideVector.minus (WideVector.ofTable columns[b].nodes) (WideVector.constant 64)) (WideVector.sigma (fun (k : Fin 31) => WideVector.ofTable partTables[k][b]))) = true := by decide +kernel

end Frankl.Clock0905.Data
