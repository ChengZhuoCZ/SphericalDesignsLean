import SphericalDesigns.Gram.Differences.D29
import SphericalDesigns.Gram.Patches.P034
import SphericalDesigns.Gram.Sets.S28

namespace SphericalDesigns.Construction.Gram.S29
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P034.sheet + 0)
noncomputable def sheet : Sheet := S28.sheet + newRows
noncomputable def spec := Use29.selection.spec directory
theorem added : Exact bank (Change.overlay D29.updates) newRows :=
  (Exact.add P034.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use29.selection)) sheet :=
  Change.result (s:=D29.previous) S28.good added D29.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use29.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use29.selection.weights directory) spec := Use29.valid
end
end SphericalDesigns.Construction.Gram.S29
