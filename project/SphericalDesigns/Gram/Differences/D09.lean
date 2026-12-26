import SphericalDesigns.Gram.Change
import SphericalDesigns.Gram.Patches.P010.Inputs
import SphericalDesigns.Gram.Weights.Use09
import SphericalDesigns.Gram.Weights.Use07

namespace SphericalDesigns.Construction.Gram.D09
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def previous : Option Selection := some Use07.selection
noncomputable def updates : List Patch := [P010.patch]
theorem r0 : Change.run directory previous Use09.selection updates 0 32 := by decide +kernel
theorem r32 : Change.run directory previous Use09.selection updates 32 32 := by decide +kernel
theorem r64 : Change.run directory previous Use09.selection updates 64 32 := by decide +kernel
theorem r96 : Change.run directory previous Use09.selection updates 96 32 := by decide +kernel
theorem r128 : Change.run directory previous Use09.selection updates 128 32 := by decide +kernel
theorem r160 : Change.run directory previous Use09.selection updates 160 32 := by decide +kernel
theorem r192 : Change.run directory previous Use09.selection updates 192 32 := by decide +kernel
theorem r224 : Change.run directory previous Use09.selection updates 224 32 := by decide +kernel
theorem r256 : Change.run directory previous Use09.selection updates 256 32 := by decide +kernel
theorem r288 : Change.run directory previous Use09.selection updates 288 16 := by decide +kernel

theorem correct : Change.run directory previous Use09.selection updates 0 304 :=
  (Change.append (Change.append (Change.append r0 r32) (Change.append r64 (Change.append r96 r128))) (Change.append (Change.append r160 r192) (Change.append r224 (Change.append r256 r288))))
end
end SphericalDesigns.Construction.Gram.D09
