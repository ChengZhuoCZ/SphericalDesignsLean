import SphericalDesigns.Gram.Differences.D17
import SphericalDesigns.Gram.Patches.P022
import SphericalDesigns.Gram.Sets.S16

namespace SphericalDesigns.Construction.Gram.S17
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P022.sheet + 0)
noncomputable def sheet : Sheet := S16.sheet + newRows
noncomputable def spec := Use17.selection.spec directory
theorem added : Exact bank (Change.overlay D17.updates) newRows :=
  (Exact.add P022.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use17.selection)) sheet :=
  Change.result (s:=D17.previous) S16.good added D17.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use17.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use17.selection.weights directory) spec := Use17.valid
end
end SphericalDesigns.Construction.Gram.S17
