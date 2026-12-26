import SphericalDesigns.Gram.Differences.D13
import SphericalDesigns.Gram.Patches.P018
import SphericalDesigns.Gram.Sets.S12

namespace SphericalDesigns.Construction.Gram.S13
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P018.sheet + 0)
noncomputable def sheet : Sheet := S12.sheet + newRows
noncomputable def spec := Use13.selection.spec directory
theorem added : Exact bank (Change.overlay D13.updates) newRows :=
  (Exact.add P018.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use13.selection)) sheet :=
  Change.result (s:=D13.previous) S12.good added D13.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use13.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use13.selection.weights directory) spec := Use13.valid
end
end SphericalDesigns.Construction.Gram.S13
