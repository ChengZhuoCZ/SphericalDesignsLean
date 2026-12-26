import SphericalDesigns.Gram.Differences.D06
import SphericalDesigns.Gram.Patches.P008
import SphericalDesigns.Gram.Sets.S05

namespace SphericalDesigns.Construction.Gram.S06
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P008.sheet + 0)
noncomputable def sheet : Sheet := S05.sheet + newRows
noncomputable def spec := Use06.selection.spec directory
theorem added : Exact bank (Change.overlay D06.updates) newRows :=
  (Exact.add P008.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use06.selection)) sheet :=
  Change.result (s:=D06.previous) S05.good added D06.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use06.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use06.selection.weights directory) spec := Use06.valid
end
end SphericalDesigns.Construction.Gram.S06
