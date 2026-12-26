import SphericalDesigns.Gram.Differences.D25
import SphericalDesigns.Gram.Patches.P030
import SphericalDesigns.Gram.Sets.S24

namespace SphericalDesigns.Construction.Gram.S25
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P030.sheet + 0)
noncomputable def sheet : Sheet := S24.sheet + newRows
noncomputable def spec := Use25.selection.spec directory
theorem added : Exact bank (Change.overlay D25.updates) newRows :=
  (Exact.add P030.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use25.selection)) sheet :=
  Change.result (s:=D25.previous) S24.good added D25.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use25.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use25.selection.weights directory) spec := Use25.valid
end
end SphericalDesigns.Construction.Gram.S25
