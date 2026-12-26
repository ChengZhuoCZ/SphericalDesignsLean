import SphericalDesigns.Gram.Differences.D36
import SphericalDesigns.Gram.Patches.P041
import SphericalDesigns.Gram.Sets.S35

namespace SphericalDesigns.Construction.Gram.S36
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P041.sheet + 0)
noncomputable def sheet : Sheet := S35.sheet + newRows
noncomputable def spec := Use36.selection.spec directory
theorem added : Exact bank (Change.overlay D36.updates) newRows :=
  (Exact.add P041.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use36.selection)) sheet :=
  Change.result (s:=D36.previous) S35.good added D36.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use36.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use36.selection.weights directory) spec := Use36.valid
end
end SphericalDesigns.Construction.Gram.S36
