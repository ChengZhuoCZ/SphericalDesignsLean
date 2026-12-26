import SphericalDesigns.Gram.Differences.D11
import SphericalDesigns.Gram.Patches.P016
import SphericalDesigns.Gram.Sets.S10

namespace SphericalDesigns.Construction.Gram.S11
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P016.sheet + 0)
noncomputable def sheet : Sheet := S10.sheet + newRows
noncomputable def spec := Use11.selection.spec directory
theorem added : Exact bank (Change.overlay D11.updates) newRows :=
  (Exact.add P016.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use11.selection)) sheet :=
  Change.result (s:=D11.previous) S10.good added D11.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use11.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use11.selection.weights directory) spec := Use11.valid
end
end SphericalDesigns.Construction.Gram.S11
