import SphericalDesigns.Gram.Differences.D00
import SphericalDesigns.Gram.Patches.P000
import SphericalDesigns.Gram.Patches.P001
import SphericalDesigns.Gram.Patches.P002
import SphericalDesigns.Gram.Patches.P003
import SphericalDesigns.Gram.Patches.P004
import SphericalDesigns.Gram.Patches.P005

namespace SphericalDesigns.Construction.Gram.S00
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P000.sheet + (P001.sheet + (P002.sheet + (P003.sheet + (P004.sheet + (P005.sheet + 0))))))
noncomputable def sheet : Sheet := 0 + newRows
noncomputable def spec := Use00.selection.spec directory
theorem added : Exact bank (Change.overlay D00.updates) newRows :=
  (Exact.add P000.good (Exact.add P001.good (Exact.add P002.good (Exact.add P003.good (Exact.add P004.good (Exact.add P005.good (zero_exact bank)))))))
theorem good : Exact bank (Change.initial directory (some Use00.selection)) sheet :=
  Change.result (s:=D00.previous) (zero_exact bank) added D00.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use00.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use00.selection.weights directory) spec := Use00.valid
end
end SphericalDesigns.Construction.Gram.S00
