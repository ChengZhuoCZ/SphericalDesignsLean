import SphericalDesigns.Gram.Differences.D39
import SphericalDesigns.Gram.Patches.P044
import SphericalDesigns.Gram.Sets.S38

namespace SphericalDesigns.Construction.Gram.S39
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P044.sheet + 0)
noncomputable def sheet : Sheet := S38.sheet + newRows
noncomputable def spec := Use39.selection.spec directory
theorem added : Exact bank (Change.overlay D39.updates) newRows :=
  (Exact.add P044.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use39.selection)) sheet :=
  Change.result (s:=D39.previous) S38.good added D39.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use39.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use39.selection.weights directory) spec := Use39.valid
end
end SphericalDesigns.Construction.Gram.S39
