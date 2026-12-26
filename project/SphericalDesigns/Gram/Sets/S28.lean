import SphericalDesigns.Gram.Differences.D28
import SphericalDesigns.Gram.Patches.P033
import SphericalDesigns.Gram.Sets.S27

namespace SphericalDesigns.Construction.Gram.S28
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P033.sheet + 0)
noncomputable def sheet : Sheet := S27.sheet + newRows
noncomputable def spec := Use28.selection.spec directory
theorem added : Exact bank (Change.overlay D28.updates) newRows :=
  (Exact.add P033.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use28.selection)) sheet :=
  Change.result (s:=D28.previous) S27.good added D28.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use28.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use28.selection.weights directory) spec := Use28.valid
end
end SphericalDesigns.Construction.Gram.S28
