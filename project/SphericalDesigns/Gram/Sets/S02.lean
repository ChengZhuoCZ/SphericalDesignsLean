import SphericalDesigns.Gram.Differences.D02
import SphericalDesigns.Gram.Patches.P006
import SphericalDesigns.Gram.Sets.S00

namespace SphericalDesigns.Construction.Gram.S02
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P006.sheet + 0)
noncomputable def sheet : Sheet := S00.sheet + newRows
noncomputable def spec := Use02.selection.spec directory
theorem added : Exact bank (Change.overlay D02.updates) newRows :=
  (Exact.add P006.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use02.selection)) sheet :=
  Change.result (s:=D02.previous) S00.good added D02.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use02.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use02.selection.weights directory) spec := Use02.valid
end
end SphericalDesigns.Construction.Gram.S02
