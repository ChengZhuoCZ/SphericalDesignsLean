import SphericalDesigns.Gram.Differences.D41
import SphericalDesigns.Gram.Patches.P052
import SphericalDesigns.Gram.Sets.S40

namespace SphericalDesigns.Construction.Gram.S41
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P052.sheet + 0)
noncomputable def sheet : Sheet := S40.sheet + newRows
noncomputable def spec := Use41.selection.spec directory
theorem added : Exact bank (Change.overlay D41.updates) newRows :=
  (Exact.add P052.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use41.selection)) sheet :=
  Change.result (s:=D41.previous) S40.good added D41.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use41.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use41.selection.weights directory) spec := Use41.valid
end
end SphericalDesigns.Construction.Gram.S41
