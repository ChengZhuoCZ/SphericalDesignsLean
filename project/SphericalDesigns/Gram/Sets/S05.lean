import SphericalDesigns.Gram.Differences.D05
import SphericalDesigns.Gram.Patches.P007
import SphericalDesigns.Gram.Sets.S02

namespace SphericalDesigns.Construction.Gram.S05
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P007.sheet + 0)
noncomputable def sheet : Sheet := S02.sheet + newRows
noncomputable def spec := Use05.selection.spec directory
theorem added : Exact bank (Change.overlay D05.updates) newRows :=
  (Exact.add P007.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use05.selection)) sheet :=
  Change.result (s:=D05.previous) S02.good added D05.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use05.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use05.selection.weights directory) spec := Use05.valid
end
end SphericalDesigns.Construction.Gram.S05
