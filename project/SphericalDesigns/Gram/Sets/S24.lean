import SphericalDesigns.Gram.Differences.D24
import SphericalDesigns.Gram.Patches.P029
import SphericalDesigns.Gram.Sets.S23

namespace SphericalDesigns.Construction.Gram.S24
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P029.sheet + 0)
noncomputable def sheet : Sheet := S23.sheet + newRows
noncomputable def spec := Use24.selection.spec directory
theorem added : Exact bank (Change.overlay D24.updates) newRows :=
  (Exact.add P029.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use24.selection)) sheet :=
  Change.result (s:=D24.previous) S23.good added D24.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use24.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use24.selection.weights directory) spec := Use24.valid
end
end SphericalDesigns.Construction.Gram.S24
