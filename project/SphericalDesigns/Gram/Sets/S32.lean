import SphericalDesigns.Gram.Differences.D32
import SphericalDesigns.Gram.Patches.P037
import SphericalDesigns.Gram.Sets.S31

namespace SphericalDesigns.Construction.Gram.S32
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P037.sheet + 0)
noncomputable def sheet : Sheet := S31.sheet + newRows
noncomputable def spec := Use32.selection.spec directory
theorem added : Exact bank (Change.overlay D32.updates) newRows :=
  (Exact.add P037.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use32.selection)) sheet :=
  Change.result (s:=D32.previous) S31.good added D32.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use32.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use32.selection.weights directory) spec := Use32.valid
end
end SphericalDesigns.Construction.Gram.S32
