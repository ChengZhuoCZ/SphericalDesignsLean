import SphericalDesigns.Gram.Differences.D22
import SphericalDesigns.Gram.Patches.P027
import SphericalDesigns.Gram.Sets.S21

namespace SphericalDesigns.Construction.Gram.S22
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P027.sheet + 0)
noncomputable def sheet : Sheet := S21.sheet + newRows
noncomputable def spec := Use22.selection.spec directory
theorem added : Exact bank (Change.overlay D22.updates) newRows :=
  (Exact.add P027.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use22.selection)) sheet :=
  Change.result (s:=D22.previous) S21.good added D22.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use22.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use22.selection.weights directory) spec := Use22.valid
end
end SphericalDesigns.Construction.Gram.S22
