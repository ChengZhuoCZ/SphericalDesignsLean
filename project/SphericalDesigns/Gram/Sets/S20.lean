import SphericalDesigns.Gram.Differences.D20
import SphericalDesigns.Gram.Patches.P025
import SphericalDesigns.Gram.Sets.S19

namespace SphericalDesigns.Construction.Gram.S20
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P025.sheet + 0)
noncomputable def sheet : Sheet := S19.sheet + newRows
noncomputable def spec := Use20.selection.spec directory
theorem added : Exact bank (Change.overlay D20.updates) newRows :=
  (Exact.add P025.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use20.selection)) sheet :=
  Change.result (s:=D20.previous) S19.good added D20.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use20.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use20.selection.weights directory) spec := Use20.valid
end
end SphericalDesigns.Construction.Gram.S20
