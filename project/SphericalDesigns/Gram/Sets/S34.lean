import SphericalDesigns.Gram.Differences.D34
import SphericalDesigns.Gram.Patches.P039
import SphericalDesigns.Gram.Sets.S33

namespace SphericalDesigns.Construction.Gram.S34
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P039.sheet + 0)
noncomputable def sheet : Sheet := S33.sheet + newRows
noncomputable def spec := Use34.selection.spec directory
theorem added : Exact bank (Change.overlay D34.updates) newRows :=
  (Exact.add P039.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use34.selection)) sheet :=
  Change.result (s:=D34.previous) S33.good added D34.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use34.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use34.selection.weights directory) spec := Use34.valid
end
end SphericalDesigns.Construction.Gram.S34
