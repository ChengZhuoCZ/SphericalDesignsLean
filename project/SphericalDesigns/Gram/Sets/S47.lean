import SphericalDesigns.Gram.Differences.D47
import SphericalDesigns.Gram.Patches.P058
import SphericalDesigns.Gram.Sets.S46

namespace SphericalDesigns.Construction.Gram.S47
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P058.sheet + 0)
noncomputable def sheet : Sheet := S46.sheet + newRows
noncomputable def spec := Use47.selection.spec directory
theorem added : Exact bank (Change.overlay D47.updates) newRows :=
  (Exact.add P058.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use47.selection)) sheet :=
  Change.result (s:=D47.previous) S46.good added D47.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use47.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use47.selection.weights directory) spec := Use47.valid
end
end SphericalDesigns.Construction.Gram.S47
