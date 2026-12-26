import SphericalDesigns.Gram.Differences.D37
import SphericalDesigns.Gram.Patches.P042
import SphericalDesigns.Gram.Sets.S36

namespace SphericalDesigns.Construction.Gram.S37
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P042.sheet + 0)
noncomputable def sheet : Sheet := S36.sheet + newRows
noncomputable def spec := Use37.selection.spec directory
theorem added : Exact bank (Change.overlay D37.updates) newRows :=
  (Exact.add P042.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use37.selection)) sheet :=
  Change.result (s:=D37.previous) S36.good added D37.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use37.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use37.selection.weights directory) spec := Use37.valid
end
end SphericalDesigns.Construction.Gram.S37
