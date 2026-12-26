import SphericalDesigns.Gram.Differences.D09
import SphericalDesigns.Gram.Patches.P010
import SphericalDesigns.Gram.Sets.S07

namespace SphericalDesigns.Construction.Gram.S09
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P010.sheet + 0)
noncomputable def sheet : Sheet := S07.sheet + newRows
noncomputable def spec := Use09.selection.spec directory
theorem added : Exact bank (Change.overlay D09.updates) newRows :=
  (Exact.add P010.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use09.selection)) sheet :=
  Change.result (s:=D09.previous) S07.good added D09.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use09.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use09.selection.weights directory) spec := Use09.valid
end
end SphericalDesigns.Construction.Gram.S09
