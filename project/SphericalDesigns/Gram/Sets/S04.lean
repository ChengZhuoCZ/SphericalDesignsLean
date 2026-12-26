import SphericalDesigns.Gram.Differences.D04
import SphericalDesigns.Gram.Sets.S02

namespace SphericalDesigns.Construction.Gram.S04
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := 0
noncomputable def sheet : Sheet := S02.sheet + newRows
noncomputable def spec := Use04.selection.spec directory
theorem added : Exact bank (Change.overlay D04.updates) newRows :=
  (zero_exact bank)
theorem good : Exact bank (Change.initial directory (some Use04.selection)) sheet :=
  Change.result (s:=D04.previous) S02.good added D04.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use04.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use04.selection.weights directory) spec := Use04.valid
end
end SphericalDesigns.Construction.Gram.S04
