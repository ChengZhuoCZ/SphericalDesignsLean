import SphericalDesigns.Gram.Differences.D07
import SphericalDesigns.Gram.Patches.P009
import SphericalDesigns.Gram.Sets.S06

namespace SphericalDesigns.Construction.Gram.S07
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P009.sheet + 0)
noncomputable def sheet : Sheet := S06.sheet + newRows
noncomputable def spec := Use07.selection.spec directory
theorem added : Exact bank (Change.overlay D07.updates) newRows :=
  (Exact.add P009.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use07.selection)) sheet :=
  Change.result (s:=D07.previous) S06.good added D07.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use07.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use07.selection.weights directory) spec := Use07.valid
end
end SphericalDesigns.Construction.Gram.S07
