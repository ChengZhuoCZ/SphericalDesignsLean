import SphericalDesigns.Gram.Differences.D14
import SphericalDesigns.Gram.Patches.P019
import SphericalDesigns.Gram.Sets.S13

namespace SphericalDesigns.Construction.Gram.S14
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P019.sheet + 0)
noncomputable def sheet : Sheet := S13.sheet + newRows
noncomputable def spec := Use14.selection.spec directory
theorem added : Exact bank (Change.overlay D14.updates) newRows :=
  (Exact.add P019.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use14.selection)) sheet :=
  Change.result (s:=D14.previous) S13.good added D14.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use14.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use14.selection.weights directory) spec := Use14.valid
end
end SphericalDesigns.Construction.Gram.S14
