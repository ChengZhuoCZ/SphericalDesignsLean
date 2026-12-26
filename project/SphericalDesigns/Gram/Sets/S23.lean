import SphericalDesigns.Gram.Differences.D23
import SphericalDesigns.Gram.Patches.P028
import SphericalDesigns.Gram.Sets.S22

namespace SphericalDesigns.Construction.Gram.S23
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P028.sheet + 0)
noncomputable def sheet : Sheet := S22.sheet + newRows
noncomputable def spec := Use23.selection.spec directory
theorem added : Exact bank (Change.overlay D23.updates) newRows :=
  (Exact.add P028.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use23.selection)) sheet :=
  Change.result (s:=D23.previous) S22.good added D23.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use23.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use23.selection.weights directory) spec := Use23.valid
end
end SphericalDesigns.Construction.Gram.S23
