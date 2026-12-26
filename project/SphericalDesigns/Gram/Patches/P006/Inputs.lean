import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P006
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨79,wideNat% "AAEA",#[
  Patch.decode (wideNat% "f/////////////zAndLp2UxSYufNkaMwf////////////654XXATz+bUuuNOgAAAgAAAAAAAAAAAAAAAAAAAAAAAAACICNvsgAAAAAAAAAAAAAAAAAAAAAAAAEYaK1S/gAAAAAAAAAAAAAAAAAAAAAAAFaAOEaN0gAAAAAAAAAAAAAAAAAAAAAAJO/tAoL8jgAAAAAAAAAAAAAAAAAAAAAKF9WYep1oOgAAAAAAAAAAAAAAAAAAAANTAjZksGQRBgAAAAAAAAAAAAAAAAAAANGhw63NcbweOgAAAAAAAAAAAAAAAAAAL4ZNk7uR8oVLAgAAAAAAAAAAAAAAAAAK16sLNrwhzsKMdgAAAAAAAAAAAAAAAAFnzFKEIR5x8+15RgAAAAAAAAAAAAAAAE1bYgu/MedvV1G+ZgAAAAAAAAAAAAAABDXEXZ183EleHVY8IgAAAAAAAAAAAAAAwbw2/coF5yMbU5N7WgAAAAAAAAAAAAADFOb8aVfXappSe+wULgAAAAAAAAAAAAAAMiI4epj6wYwB3gSTnf/////////////zMS3ss5DRz+gPe4ItBf////////////65dyBLab/g87TcAwAAAgAAAAAAAAAAAAAAAAAAAAAAAAACJTDtmgAAAAAAAAAAAAAAAAAAAAAAAAEaOAvR3gAAAAAAAAAAAAAAAAAAAAAAAFdIUoP3agAAAAAAAAAAAAAAAAAAAAAAJS4mZUDhjgAAAAAAAAAAAAAAAAAAAAAKLdG5c86VGgAAAAAAAAAAAAAAAAAAAANY6dEv39mHygAAAAAAAAAAAAAAAAAAANM5buNcEzjbFgAAAAAAAAAAAAAAAAAAL+Ra+4pg9YUAUgAAAAAAAAAAAAAAAAAK6P0pOVpfghNVGgAAAAAAAAAAAAAAAAFrJA+GHUWo+WfQZgAAAAAAAAAAAAAAAE20dkYlbkc/tsqE2gAAAAAAAAAAAAAABEHL2A7JHtHQASuawgAAAAAAAAAAAAAAwjQpOtJH/yCtKvttggAAAAAAAAAAAAADD1fakeyRFJDr25WCzgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_1 : List Patch.Pair := [
  (-64943732976090580812686199583935,entryNat% (Set00.value 1 false 16)),
  (-1655727448591440000000000000000000,entryNat% (Set00.value 1 false 15)),
  (2303474534,entryNat% (Set00.value 1 false 14)),
  (303030269047,entryNat% (Set00.value 1 false 13)),
  (23992033410522,entryNat% (Set00.value 1 false 12)),
  (2616329145170019,entryNat% (Set00.value 1 false 11)),
  (183368227193333062,entryNat% (Set00.value 1 false 10)),
  (15436778542397284850,entryNat% (Set00.value 1 false 9)),
  (974100373661228611269,entryNat% (Set00.value 1 false 8)),
  (56540909582377677832212,entryNat% (Set00.value 1 false 7)),
  (3297379304231873357862214,entryNat% (Set00.value 1 false 6)),
  (109752591019652942684353561,entryNat% (Set00.value 1 false 5)),
  (6012127734247109721718956342,entryNat% (Set00.value 1 false 4)),
  (84318901985183379445319919280,entryNat% (Set00.value 1 false 3)),
  (3846601648003213949914920704864,entryNat% (Set00.value 1 false 2)),
  (15515710169864783775838943666355,entryNat% (Set00.value 1 false 1)),
  (0,entryNat% (Set00.value 1 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_1]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_1 : List Patch.Pair := [
  (-65868987086584025090447081626832,entryNat% (Set00.value 1 true 16)),
  (-1653621290398560000000000000000000,entryNat% (Set00.value 1 true 15)),
  (2282281964,entryNat% (Set00.value 1 true 14)),
  (301086758079,entryNat% (Set00.value 1 true 13)),
  (23777174987636,entryNat% (Set00.value 1 true 12)),
  (2599225097502499,entryNat% (Set00.value 1 true 11)),
  (181821178928126478,entryNat% (Set00.value 1 true 10)),
  (15330408820578518081,entryNat% (Set00.value 1 true 9)),
  (966756465690937329550,entryNat% (Set00.value 1 true 8)),
  (56107169604637103837888,entryNat% (Set00.value 1 true 7)),
  (3276930547809976587428637,entryNat% (Set00.value 1 true 6)),
  (108742313539523971884211793,entryNat% (Set00.value 1 true 5)),
  (5985205253608763695809458073,entryNat% (Set00.value 1 true 4)),
  (83388186780862994902095859464,entryNat% (Set00.value 1 true 3)),
  (3837321256894769258662331735766,entryNat% (Set00.value 1 true 2)),
  (15625819690068655025135394948363,entryNat% (Set00.value 1 true 1)),
  (992999723710931479416956593383,entryNat% (Set00.value 1 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_1]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P006
