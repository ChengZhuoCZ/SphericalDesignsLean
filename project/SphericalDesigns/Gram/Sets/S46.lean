import SphericalDesigns.Gram.Differences.D46
import SphericalDesigns.Gram.Patches.P057
import SphericalDesigns.Gram.Sets.S45

namespace SphericalDesigns.Construction.Gram.S46
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P057.sheet + 0)
noncomputable def sheet : Sheet := S45.sheet + newRows
noncomputable def spec := Use46.selection.spec directory
theorem added : Exact bank (Change.overlay D46.updates) newRows :=
  (Exact.add P057.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use46.selection)) sheet :=
  Change.result (s:=D46.previous) S45.good added D46.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use46.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use46.selection.weights directory) spec := Use46.valid
end
end SphericalDesigns.Construction.Gram.S46
