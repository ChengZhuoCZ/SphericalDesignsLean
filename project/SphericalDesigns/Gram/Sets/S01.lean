import SphericalDesigns.Gram.Differences.D01
import SphericalDesigns.Gram.Sets.S00

namespace SphericalDesigns.Construction.Gram.S01
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := 0
noncomputable def sheet : Sheet := S00.sheet + newRows
noncomputable def spec := Use01.selection.spec directory
theorem added : Exact bank (Change.overlay D01.updates) newRows :=
  (zero_exact bank)
theorem good : Exact bank (Change.initial directory (some Use01.selection)) sheet :=
  Change.result (s:=D01.previous) S00.good added D01.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use01.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use01.selection.weights directory) spec := Use01.valid
end
end SphericalDesigns.Construction.Gram.S01
