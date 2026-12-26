import SphericalDesigns.Gram.Differences.D30
import SphericalDesigns.Gram.Patches.P035
import SphericalDesigns.Gram.Sets.S29

namespace SphericalDesigns.Construction.Gram.S30
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P035.sheet + 0)
noncomputable def sheet : Sheet := S29.sheet + newRows
noncomputable def spec := Use30.selection.spec directory
theorem added : Exact bank (Change.overlay D30.updates) newRows :=
  (Exact.add P035.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use30.selection)) sheet :=
  Change.result (s:=D30.previous) S29.good added D30.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use30.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use30.selection.weights directory) spec := Use30.valid
end
end SphericalDesigns.Construction.Gram.S30
