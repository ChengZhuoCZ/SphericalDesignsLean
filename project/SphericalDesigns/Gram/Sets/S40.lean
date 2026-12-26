import SphericalDesigns.Gram.Differences.D40
import SphericalDesigns.Gram.Patches.P045
import SphericalDesigns.Gram.Patches.P046
import SphericalDesigns.Gram.Patches.P047
import SphericalDesigns.Gram.Patches.P048
import SphericalDesigns.Gram.Patches.P049
import SphericalDesigns.Gram.Patches.P050
import SphericalDesigns.Gram.Patches.P051

namespace SphericalDesigns.Construction.Gram.S40
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P045.sheet + (P046.sheet + (P047.sheet + (P048.sheet + (P049.sheet + (P050.sheet + (P051.sheet + 0)))))))
noncomputable def sheet : Sheet := 0 + newRows
noncomputable def spec := Use40.selection.spec directory
theorem added : Exact bank (Change.overlay D40.updates) newRows :=
  (Exact.add P045.good (Exact.add P046.good (Exact.add P047.good (Exact.add P048.good (Exact.add P049.good (Exact.add P050.good (Exact.add P051.good (zero_exact bank))))))))
theorem good : Exact bank (Change.initial directory (some Use40.selection)) sheet :=
  Change.result (s:=D40.previous) (zero_exact bank) added D40.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use40.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use40.selection.weights directory) spec := Use40.valid
end
end SphericalDesigns.Construction.Gram.S40
