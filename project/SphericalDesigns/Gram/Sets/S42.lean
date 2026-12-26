import SphericalDesigns.Gram.Differences.D42
import SphericalDesigns.Gram.Patches.P053
import SphericalDesigns.Gram.Sets.S41

namespace SphericalDesigns.Construction.Gram.S42
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P053.sheet + 0)
noncomputable def sheet : Sheet := S41.sheet + newRows
noncomputable def spec := Use42.selection.spec directory
theorem added : Exact bank (Change.overlay D42.updates) newRows :=
  (Exact.add P053.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use42.selection)) sheet :=
  Change.result (s:=D42.previous) S41.good added D42.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use42.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use42.selection.weights directory) spec := Use42.valid
end
end SphericalDesigns.Construction.Gram.S42
