import SphericalDesigns.Gram.Differences.D21
import SphericalDesigns.Gram.Patches.P026
import SphericalDesigns.Gram.Sets.S19

namespace SphericalDesigns.Construction.Gram.S21
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P026.sheet + 0)
noncomputable def sheet : Sheet := S19.sheet + newRows
noncomputable def spec := Use21.selection.spec directory
theorem added : Exact bank (Change.overlay D21.updates) newRows :=
  (Exact.add P026.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use21.selection)) sheet :=
  Change.result (s:=D21.previous) S19.good added D21.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use21.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use21.selection.weights directory) spec := Use21.valid
end
end SphericalDesigns.Construction.Gram.S21
