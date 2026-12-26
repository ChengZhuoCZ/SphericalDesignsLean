import SphericalDesigns.Gram.Differences.D27
import SphericalDesigns.Gram.Patches.P032
import SphericalDesigns.Gram.Sets.S26

namespace SphericalDesigns.Construction.Gram.S27
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P032.sheet + 0)
noncomputable def sheet : Sheet := S26.sheet + newRows
noncomputable def spec := Use27.selection.spec directory
theorem added : Exact bank (Change.overlay D27.updates) newRows :=
  (Exact.add P032.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use27.selection)) sheet :=
  Change.result (s:=D27.previous) S26.good added D27.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use27.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use27.selection.weights directory) spec := Use27.valid
end
end SphericalDesigns.Construction.Gram.S27
