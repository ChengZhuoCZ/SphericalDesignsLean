import SphericalDesigns.Gram.Differences.D33
import SphericalDesigns.Gram.Patches.P038
import SphericalDesigns.Gram.Sets.S32

namespace SphericalDesigns.Construction.Gram.S33
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P038.sheet + 0)
noncomputable def sheet : Sheet := S32.sheet + newRows
noncomputable def spec := Use33.selection.spec directory
theorem added : Exact bank (Change.overlay D33.updates) newRows :=
  (Exact.add P038.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use33.selection)) sheet :=
  Change.result (s:=D33.previous) S32.good added D33.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use33.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use33.selection.weights directory) spec := Use33.valid
end
end SphericalDesigns.Construction.Gram.S33
