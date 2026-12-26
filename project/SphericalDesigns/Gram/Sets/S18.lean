import SphericalDesigns.Gram.Differences.D18
import SphericalDesigns.Gram.Patches.P023
import SphericalDesigns.Gram.Sets.S16

namespace SphericalDesigns.Construction.Gram.S18
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P023.sheet + 0)
noncomputable def sheet : Sheet := S16.sheet + newRows
noncomputable def spec := Use18.selection.spec directory
theorem added : Exact bank (Change.overlay D18.updates) newRows :=
  (Exact.add P023.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use18.selection)) sheet :=
  Change.result (s:=D18.previous) S16.good added D18.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use18.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use18.selection.weights directory) spec := Use18.valid
end
end SphericalDesigns.Construction.Gram.S18
