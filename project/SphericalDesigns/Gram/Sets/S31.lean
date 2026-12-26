import SphericalDesigns.Gram.Differences.D31
import SphericalDesigns.Gram.Patches.P036
import SphericalDesigns.Gram.Sets.S30

namespace SphericalDesigns.Construction.Gram.S31
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P036.sheet + 0)
noncomputable def sheet : Sheet := S30.sheet + newRows
noncomputable def spec := Use31.selection.spec directory
theorem added : Exact bank (Change.overlay D31.updates) newRows :=
  (Exact.add P036.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use31.selection)) sheet :=
  Change.result (s:=D31.previous) S30.good added D31.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use31.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use31.selection.weights directory) spec := Use31.valid
end
end SphericalDesigns.Construction.Gram.S31
