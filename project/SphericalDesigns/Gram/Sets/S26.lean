import SphericalDesigns.Gram.Differences.D26
import SphericalDesigns.Gram.Patches.P031
import SphericalDesigns.Gram.Sets.S25

namespace SphericalDesigns.Construction.Gram.S26
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P031.sheet + 0)
noncomputable def sheet : Sheet := S25.sheet + newRows
noncomputable def spec := Use26.selection.spec directory
theorem added : Exact bank (Change.overlay D26.updates) newRows :=
  (Exact.add P031.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use26.selection)) sheet :=
  Change.result (s:=D26.previous) S25.good added D26.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use26.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use26.selection.weights directory) spec := Use26.valid
end
end SphericalDesigns.Construction.Gram.S26
