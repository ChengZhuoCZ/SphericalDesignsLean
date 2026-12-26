import SphericalDesigns.Gram.Differences.D19
import SphericalDesigns.Gram.Patches.P024
import SphericalDesigns.Gram.Sets.S18

namespace SphericalDesigns.Construction.Gram.S19
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P024.sheet + 0)
noncomputable def sheet : Sheet := S18.sheet + newRows
noncomputable def spec := Use19.selection.spec directory
theorem added : Exact bank (Change.overlay D19.updates) newRows :=
  (Exact.add P024.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use19.selection)) sheet :=
  Change.result (s:=D19.previous) S18.good added D19.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use19.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use19.selection.weights directory) spec := Use19.valid
end
end SphericalDesigns.Construction.Gram.S19
