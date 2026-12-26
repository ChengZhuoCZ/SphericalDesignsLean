import SphericalDesigns.Gram.Differences.D15
import SphericalDesigns.Gram.Patches.P020
import SphericalDesigns.Gram.Sets.S14

namespace SphericalDesigns.Construction.Gram.S15
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P020.sheet + 0)
noncomputable def sheet : Sheet := S14.sheet + newRows
noncomputable def spec := Use15.selection.spec directory
theorem added : Exact bank (Change.overlay D15.updates) newRows :=
  (Exact.add P020.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use15.selection)) sheet :=
  Change.result (s:=D15.previous) S14.good added D15.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use15.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use15.selection.weights directory) spec := Use15.valid
end
end SphericalDesigns.Construction.Gram.S15
