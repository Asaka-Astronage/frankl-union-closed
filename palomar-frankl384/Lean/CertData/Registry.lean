module

public import BankModel

@[expose] public section

namespace Frankl.Certificate.Data
open Frankl.Grid Frankl.GridRounding
set_option maxRecDepth 16000
set_option maxHeartbeats 0

def finiteIds : List ℕ := [0,1,2,3,4,5,6,7,8,9]
private theorem alignFinite00 : aligned Finite00.bank = true := by decide +kernel
private theorem alignFinite01 : aligned Finite01.bank = true := by decide +kernel
private theorem alignFinite02 : aligned Finite02.bank = true := by decide +kernel
private theorem alignFinite03 : aligned Finite03.bank = true := by decide +kernel
private theorem alignFinite04 : aligned Finite04.bank = true := by decide +kernel
private theorem alignFinite05 : aligned Finite05.bank = true := by decide +kernel
private theorem alignFinite06 : aligned Finite06.bank = true := by decide +kernel
private theorem alignFinite07 : aligned Finite07.bank = true := by decide +kernel
private theorem alignFinite08 : aligned Finite08.bank = true := by decide +kernel
private theorem alignFinite09 : aligned Finite09.bank = true := by decide +kernel
theorem finiteRegistered {j : ℕ} (used : j∈finiteIds) :
    Nonempty (Registered (fun n => finiteNode j n) 1 false) := by
  simp only [finiteIds,List.mem_cons,List.not_mem_nil,or_false] at used
  rcases used with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨⟨makeModel Finite00.bank Finite00.accepted alignFinite00,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Finite01.bank Finite01.accepted alignFinite01,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Finite02.bank Finite02.accepted alignFinite02,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Finite03.bank Finite03.accepted alignFinite03,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Finite04.bank Finite04.accepted alignFinite04,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Finite05.bank Finite05.accepted alignFinite05,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Finite06.bank Finite06.accepted alignFinite06,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Finite07.bank Finite07.accepted alignFinite07,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Finite08.bank Finite08.accepted alignFinite08,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Finite09.bank Finite09.accepted alignFinite09,by decide +kernel,rfl⟩⟩
def phaseIds : List ℕ := [0,1,2,3,5,6,7,8]
private theorem alignPhase00 : aligned Phase00.bank = true := by decide +kernel
private theorem alignPhase01 : aligned Phase01.bank = true := by decide +kernel
private theorem alignPhase02 : aligned Phase02.bank = true := by decide +kernel
private theorem alignPhase03 : aligned Phase03.bank = true := by decide +kernel
private theorem alignPhase05 : aligned Phase05.bank = true := by decide +kernel
private theorem alignPhase06 : aligned Phase06.bank = true := by decide +kernel
private theorem alignPhase07 : aligned Phase07.bank = true := by decide +kernel
private theorem alignPhase08 : aligned Phase08.bank = true := by decide +kernel
theorem phaseRegistered {j : ℕ} (used : j∈phaseIds) :
    Nonempty (Registered (fun n => phaseNode j n) 1 true) := by
  simp only [phaseIds,List.mem_cons,List.not_mem_nil,or_false] at used
  rcases used with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact ⟨⟨makeModel Phase00.bank Phase00.accepted alignPhase00,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Phase01.bank Phase01.accepted alignPhase01,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Phase02.bank Phase02.accepted alignPhase02,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Phase03.bank Phase03.accepted alignPhase03,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Phase05.bank Phase05.accepted alignPhase05,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Phase06.bank Phase06.accepted alignPhase06,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Phase07.bank Phase07.accepted alignPhase07,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Phase08.bank Phase08.accepted alignPhase08,by decide +kernel,rfl⟩⟩
def spectralIds : List ℕ := [0,1,2,3]
private theorem alignSpectral00 : aligned Spectral00.bank = true := by decide +kernel
private theorem alignSpectral01 : aligned Spectral01.bank = true := by decide +kernel
private theorem alignSpectral02 : aligned Spectral02.bank = true := by decide +kernel
private theorem alignSpectral03 : aligned Spectral03.bank = true := by decide +kernel
theorem spectralRegistered {j : ℕ} (used : j∈spectralIds) :
    Nonempty (Registered (fun n => spectralNode j n) (53/100) false) := by
  simp only [spectralIds,List.mem_cons,List.not_mem_nil,or_false] at used
  rcases used with rfl | rfl | rfl | rfl
  · exact ⟨⟨makeModel Spectral00.bank Spectral00.accepted alignSpectral00,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Spectral01.bank Spectral01.accepted alignSpectral01,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Spectral02.bank Spectral02.accepted alignSpectral02,by decide +kernel,rfl⟩⟩
  · exact ⟨⟨makeModel Spectral03.bank Spectral03.accepted alignSpectral03,by decide +kernel,rfl⟩⟩
end Frankl.Certificate.Data
#print axioms Frankl.Certificate.Data.spectralRegistered
