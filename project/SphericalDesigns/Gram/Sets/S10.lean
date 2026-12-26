import SphericalDesigns.Gram.Differences.D10
import SphericalDesigns.Gram.Patches.P011
import SphericalDesigns.Gram.Patches.P012
import SphericalDesigns.Gram.Patches.P013
import SphericalDesigns.Gram.Patches.P014
import SphericalDesigns.Gram.Patches.P015
import SphericalDesigns.Gram.Sets.S09

namespace SphericalDesigns.Construction.Gram.S10
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false

noncomputable def newRows : Sheet := (P011.sheet + (P012.sheet + (P013.sheet + (P014.sheet + (P015.sheet + 0)))))
noncomputable def sheet : Sheet := S09.sheet + newRows
noncomputable def spec := Use10.selection.spec directory
theorem added : Exact bank (Change.overlay D10.updates) newRows :=
  (Exact.add P011.good (Exact.add P012.good (Exact.add P013.good (Exact.add P014.good (Exact.add P015.good (zero_exact bank))))))
theorem good : Exact bank (Change.initial directory (some Use10.selection)) sheet :=
  Change.result (s:=D10.previous) S09.good added D10.correct
theorem verified : Exact bank (truncated (Low.endAt spec.r) (Use10.selection.weights directory)) sheet :=
  good
theorem fit : WeightsFit (Use10.selection.weights directory) spec := Use10.valid
end
end SphericalDesigns.Construction.Gram.S10
