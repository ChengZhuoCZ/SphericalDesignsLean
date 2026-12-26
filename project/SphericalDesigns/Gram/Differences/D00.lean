import SphericalDesigns.Gram.Change
import SphericalDesigns.Gram.Patches.P000.Inputs
import SphericalDesigns.Gram.Patches.P001.Inputs
import SphericalDesigns.Gram.Patches.P002.Inputs
import SphericalDesigns.Gram.Patches.P003.Inputs
import SphericalDesigns.Gram.Patches.P004.Inputs
import SphericalDesigns.Gram.Patches.P005.Inputs
import SphericalDesigns.Gram.Weights.Use00

namespace SphericalDesigns.Construction.Gram.D00
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def previous : Option Selection := none
noncomputable def updates : List Patch := [P000.patch,P001.patch,P002.patch,P003.patch,P004.patch,P005.patch]
theorem r0 : Change.run directory previous Use00.selection updates 0 16 := by decide +kernel
theorem r16 : Change.run directory previous Use00.selection updates 16 16 := by decide +kernel
theorem r32 : Change.run directory previous Use00.selection updates 32 16 := by decide +kernel
theorem r48 : Change.run directory previous Use00.selection updates 48 16 := by decide +kernel
theorem r64 : Change.run directory previous Use00.selection updates 64 16 := by decide +kernel
theorem r80 : Change.run directory previous Use00.selection updates 80 16 := by decide +kernel
theorem r96 : Change.run directory previous Use00.selection updates 96 16 := by decide +kernel
theorem r112 : Change.run directory previous Use00.selection updates 112 16 := by decide +kernel
theorem r128 : Change.run directory previous Use00.selection updates 128 16 := by decide +kernel
theorem r144 : Change.run directory previous Use00.selection updates 144 16 := by decide +kernel
theorem r160 : Change.run directory previous Use00.selection updates 160 16 := by decide +kernel
theorem r176 : Change.run directory previous Use00.selection updates 176 16 := by decide +kernel
theorem r192 : Change.run directory previous Use00.selection updates 192 16 := by decide +kernel
theorem r208 : Change.run directory previous Use00.selection updates 208 16 := by decide +kernel
theorem r224 : Change.run directory previous Use00.selection updates 224 16 := by decide +kernel
theorem r240 : Change.run directory previous Use00.selection updates 240 16 := by decide +kernel
theorem r256 : Change.run directory previous Use00.selection updates 256 16 := by decide +kernel
theorem r272 : Change.run directory previous Use00.selection updates 272 16 := by decide +kernel
theorem r288 : Change.run directory previous Use00.selection updates 288 16 := by decide +kernel

theorem correct : Change.run directory previous Use00.selection updates 0 304 :=
  (Change.append (Change.append (Change.append (Change.append r0 r16) (Change.append r32 r48)) (Change.append (Change.append r64 r80) (Change.append r96 (Change.append r112 r128)))) (Change.append (Change.append (Change.append r144 r160) (Change.append r176 (Change.append r192 r208))) (Change.append (Change.append r224 r240) (Change.append r256 (Change.append r272 r288)))))
end
end SphericalDesigns.Construction.Gram.D00
