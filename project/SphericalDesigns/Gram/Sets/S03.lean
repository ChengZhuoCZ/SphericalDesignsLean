import SphericalDesigns.Gram.Differences.D03
import SphericalDesigns.Gram.Sets.S02

namespace SphericalDesigns.Construction.Gram.S03
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := 0
noncomputable def sheet : Sheet := S02.sheet + newRows
noncomputable def spec := Use03.selection.spec directory
theorem added : Exact bank (Change.overlay D03.updates) newRows :=
  (zero_exact bank)
theorem good : Exact bank (Change.initial directory (some Use03.selection)) sheet :=
  Change.result (s:=D03.previous) S02.good added D03.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use03.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use03.selection.weights directory) spec := Use03.valid
end
end SphericalDesigns.Construction.Gram.S03
