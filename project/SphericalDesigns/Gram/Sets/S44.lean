import SphericalDesigns.Gram.Differences.D44
import SphericalDesigns.Gram.Patches.P055
import SphericalDesigns.Gram.Sets.S43

namespace SphericalDesigns.Construction.Gram.S44
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P055.sheet + 0)
noncomputable def sheet : Sheet := S43.sheet + newRows
noncomputable def spec := Use44.selection.spec directory
theorem added : Exact bank (Change.overlay D44.updates) newRows :=
  (Exact.add P055.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use44.selection)) sheet :=
  Change.result (s:=D44.previous) S43.good added D44.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use44.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use44.selection.weights directory) spec := Use44.valid
end
end SphericalDesigns.Construction.Gram.S44
