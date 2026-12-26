import SphericalDesigns.Gram.Differences.D38
import SphericalDesigns.Gram.Patches.P043
import SphericalDesigns.Gram.Sets.S37

namespace SphericalDesigns.Construction.Gram.S38
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P043.sheet + 0)
noncomputable def sheet : Sheet := S37.sheet + newRows
noncomputable def spec := Use38.selection.spec directory
theorem added : Exact bank (Change.overlay D38.updates) newRows :=
  (Exact.add P043.good (zero_exact bank))
theorem good : Exact bank (Change.initial directory (some Use38.selection)) sheet :=
  Change.result (s:=D38.previous) S37.good added D38.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use38.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use38.selection.weights directory) spec := Use38.valid
end
end SphericalDesigns.Construction.Gram.S38
