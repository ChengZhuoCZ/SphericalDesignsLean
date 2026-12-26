import SphericalDesigns.Gram.Differences.D16
import SphericalDesigns.Gram.Patches.P021
import SphericalDesigns.Gram.Sets.S15

namespace SphericalDesigns.Construction.Gram.S16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P021.sheet + 0)
noncomputable def sheet : Sheet := S15.sheet + newRows
noncomputable def spec := Use16.selection.spec directory
theorem added : Exact bank (Change.overlay D16.updates) newRows :=
  (Exact.add P021.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use16.selection)) sheet :=
  Change.result (s:=D16.previous) S15.good added D16.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use16.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use16.selection.weights directory) spec := Use16.valid
end
end SphericalDesigns.Construction.Gram.S16
