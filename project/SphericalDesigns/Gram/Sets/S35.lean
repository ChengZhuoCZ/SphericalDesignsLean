import SphericalDesigns.Gram.Differences.D35
import SphericalDesigns.Gram.Patches.P040
import SphericalDesigns.Gram.Sets.S34

namespace SphericalDesigns.Construction.Gram.S35
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P040.sheet + 0)
noncomputable def sheet : Sheet := S34.sheet + newRows
noncomputable def spec := Use35.selection.spec directory
theorem added : Exact bank (Change.overlay D35.updates) newRows :=
  (Exact.add P040.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use35.selection)) sheet :=
  Change.result (s:=D35.previous) S34.good added D35.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use35.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use35.selection.weights directory) spec := Use35.valid
end
end SphericalDesigns.Construction.Gram.S35
