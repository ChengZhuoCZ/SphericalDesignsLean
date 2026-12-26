import SphericalDesigns.Gram.Patches.P042.Inputs

namespace SphericalDesigns.Construction.Gram.P042.B020
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def vals0 : Array ℤ := #[
  -Int.ofNat (wideNat% "AACMNkcND6oRr36YF6QTSXpVAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAOxEVnKbR1crvzhl1z79re4AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABUMl/Jv+Qtm6pnH1Qxx6epyAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAG0XNvQg/H07UYCztsI0NPflAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAixcPHODy7Xtp2O6tkFcJPWR"),
  -Int.ofNat (wideNat% "AACpx7SX6Cg3izJrlRUZ9aO/AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAP/3xLnzxVcekTJ1xZizFH3AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABVCGUUwsMlrjUOs1md44VxWAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAG0v919X/k+SSfln4LRRLVd0"),
  -Int.ofNat (wideNat% "AAAbf0/85+gf1pBwRkRBO6LVAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAC5T/OOxreTWcaL7LRfp+oYAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQgmpm16uthM2Bxc0F0hQIIAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABVkC6tZVzIsmBFrf2xXJzLW"),
  -Int.ofNat (wideNat% "AAAhDEDHHO3VUtwYz+ROce/MAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADHWZyc6YWbqDWVXNAukTaaAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAQjjuvRepBU/LE5E9ACCjpk"),
  -Int.ofNat (wideNat% "AAAFTfzrEQSQIcOdXXPcSy4IAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAjwYaCfVd5du31BjNiZs6VAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADL34k1tdf4A6zJjuPEkfKp"),
  -Int.ofNat (wideNat% "AAAGNbbj1Ynuyhc/GYmcIAb7AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAlgzMOYelh7qonrQZQSEeX"),
  -Int.ofNat (wideNat% "7j1DQhPD3ikHn2R81Er1AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAGRV3o6JKJds+/5myaq0ll"),
  -Int.ofNat (wideNat% "AAABCpLndsuPoyg9pT/BQMU0"),
  -Int.ofNat (wideNat% "I38uhGrRsdQZCgPps5I7")]
noncomputable def vals1 : Array ℤ := #[
  -Int.ofNat (wideNat% "g+ucK7fIC3jvl7uHiRRH"),
  0,
  0,
  0,
  0,
  0,
  0,
  0,
  0]
noncomputable def getLine : Sheet := fun e i => ((if e then vals1 else vals0)[i-720]?).getD 0

theorem f720 : getLine false 720 = Patch.fold 720 (patch.overlap 720) (data false) := by decide +kernel
theorem t720 : getLine true 720 = Patch.fold 720 (patch.overlap 720) (data true) := by decide +kernel
theorem line720 : patch.ready bank getLine 720 1 := Patch.one prepared f720 t720

theorem f721 : getLine false 721 = Patch.fold 721 (patch.overlap 721) (data false) := by decide +kernel
theorem t721 : getLine true 721 = Patch.fold 721 (patch.overlap 721) (data true) := by decide +kernel
theorem line721 : patch.ready bank getLine 721 1 := Patch.one prepared f721 t721

theorem f722 : getLine false 722 = Patch.fold 722 (patch.overlap 722) (data false) := by decide +kernel
theorem t722 : getLine true 722 = Patch.fold 722 (patch.overlap 722) (data true) := by decide +kernel
theorem line722 : patch.ready bank getLine 722 1 := Patch.one prepared f722 t722

theorem f723 : getLine false 723 = Patch.fold 723 (patch.overlap 723) (data false) := by decide +kernel
theorem t723 : getLine true 723 = Patch.fold 723 (patch.overlap 723) (data true) := by decide +kernel
theorem line723 : patch.ready bank getLine 723 1 := Patch.one prepared f723 t723

theorem f724 : getLine false 724 = Patch.fold 724 (patch.overlap 724) (data false) := by decide +kernel
theorem t724 : getLine true 724 = Patch.fold 724 (patch.overlap 724) (data true) := by decide +kernel
theorem line724 : patch.ready bank getLine 724 1 := Patch.one prepared f724 t724

theorem f725 : getLine false 725 = Patch.fold 725 (patch.overlap 725) (data false) := by decide +kernel
theorem t725 : getLine true 725 = Patch.fold 725 (patch.overlap 725) (data true) := by decide +kernel
theorem line725 : patch.ready bank getLine 725 1 := Patch.one prepared f725 t725

theorem f726 : getLine false 726 = Patch.fold 726 (patch.overlap 726) (data false) := by decide +kernel
theorem t726 : getLine true 726 = Patch.fold 726 (patch.overlap 726) (data true) := by decide +kernel
theorem line726 : patch.ready bank getLine 726 1 := Patch.one prepared f726 t726

theorem f727 : getLine false 727 = Patch.fold 727 (patch.overlap 727) (data false) := by decide +kernel
theorem t727 : getLine true 727 = Patch.fold 727 (patch.overlap 727) (data true) := by decide +kernel
theorem line727 : patch.ready bank getLine 727 1 := Patch.one prepared f727 t727

theorem f728 : getLine false 728 = Patch.fold 728 (patch.overlap 728) (data false) := by decide +kernel
theorem t728 : getLine true 728 = Patch.fold 728 (patch.overlap 728) (data true) := by decide +kernel
theorem line728 : patch.ready bank getLine 728 1 := Patch.one prepared f728 t728
theorem done : patch.ready bank getLine 720 9 :=
  (Patch.append (Patch.append (Patch.append line720 line721) (Patch.append line722 line723)) (Patch.append (Patch.append line724 line725) (Patch.append line726 (Patch.append line727 line728))))
end
end SphericalDesigns.Construction.Gram.P042.B020
