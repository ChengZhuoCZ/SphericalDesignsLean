import SphericalDesigns.Gram.Differences.D08
import SphericalDesigns.Gram.Sets.S07

namespace SphericalDesigns.Construction.Gram.S08
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := 0
noncomputable def sheet : Sheet := S07.sheet + newRows
noncomputable def spec := Use08.selection.spec directory
theorem added : Exact bank (Change.overlay D08.updates) newRows :=
  (zero_exact bank)
theorem good : Exact bank (Change.initial directory (some Use08.selection)) sheet :=
  Change.result (s:=D08.previous) S07.good added D08.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use08.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use08.selection.weights directory) spec := Use08.valid
end
end SphericalDesigns.Construction.Gram.S08
