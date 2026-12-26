import SphericalDesigns.Gram.Differences.D43
import SphericalDesigns.Gram.Patches.P054
import SphericalDesigns.Gram.Sets.S42

namespace SphericalDesigns.Construction.Gram.S43
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P054.sheet + 0)
noncomputable def sheet : Sheet := S42.sheet + newRows
noncomputable def spec := Use43.selection.spec directory
theorem added : Exact bank (Change.overlay D43.updates) newRows :=
  (Exact.add P054.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use43.selection)) sheet :=
  Change.result (s:=D43.previous) S42.good added D43.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use43.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use43.selection.weights directory) spec := Use43.valid
end
end SphericalDesigns.Construction.Gram.S43
