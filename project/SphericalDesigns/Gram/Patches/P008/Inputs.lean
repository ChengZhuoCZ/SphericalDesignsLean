import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P008
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨63,wideNat% "AAAB",#[
  Patch.decode (wideNat% "gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf////////////c+T78rUSiwTszxG+K1agAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf//////////////////////////////wf////////////////////////////3pnf//////////////////////////8IX6pf////////////////////////+YufGLef///////////////////////ZtwONSkjf/////////////////////zlMxgQ5J/nf///////////////////8jBEG31W9pBvf//////////////////MzIBMIVOamDPPf////////////////2gm0g3Gdugkh24If//////////////+rj7B/Z5yQlKMWhQ4f/////////////4LKB/cT6fHjWQLkxEsf/////////////+hCCdynbnFRscJN6izgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf////////////dAHESO3/Lh1808qiAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf//////////////////////////////wf////////////////////////////3q+f//////////////////////////8I/0if////////////////////////+Y/INnTf///////////////////////Zz7E50t5f/////////////////////znM2tB1NNkf///////////////////8jkrOfhnr/Mzf//////////////////M7YFV2tKq1ylwf////////////////2iIs4o4HR+FJNoTf//////////////+rxh5HjPfMlN9xHolf/////////////4MavdEu3PBtRhmxti0gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_0 : List Patch.Pair := [
  (0,entryNat% (Set00.value 0 false 16)),
  (-11357589476480910000000000000000000,entryNat% (Set00.value 0 false 15)),
  (0,entryNat% (Set00.value 0 false 14)),
  (0,entryNat% (Set00.value 0 false 13)),
  (0,entryNat% (Set00.value 0 false 12)),
  (-16,entryNat% (Set00.value 0 false 11)),
  (-34114,entryNat% (Set00.value 0 false 10)),
  (-64750302,entryNat% (Set00.value 0 false 9)),
  (-110610032173,entryNat% (Set00.value 0 false 8)),
  (-167955687584903,entryNat% (Set00.value 0 false 7)),
  (-223153120772566172,entryNat% (Set00.value 0 false 6)),
  (-254134967008719015117,entryNat% (Set00.value 0 false 5)),
  (-241181859168150130054800,entryNat% (Set00.value 0 false 4)),
  (-183111170812821571651708397,entryNat% (Set00.value 0 false 3)),
  (-104266862126638026071786358235,entryNat% (Set00.value 0 false 2)),
  (-39580976916834858282060160247628,entryNat% (Set00.value 0 false 1)),
  (0,entryNat% (Set00.value 0 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_0]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_0 : List Patch.Pair := [
  (0,entryNat% (Set00.value 0 true 16)),
  (-11366711035636117457072585508868774,entryNat% (Set00.value 0 true 15)),
  (0,entryNat% (Set00.value 0 true 14)),
  (0,entryNat% (Set00.value 0 true 13)),
  (0,entryNat% (Set00.value 0 true 12)),
  (-16,entryNat% (Set00.value 0 true 11)),
  (-34201,entryNat% (Set00.value 0 true 10)),
  (-64913751,entryNat% (Set00.value 0 true 9)),
  (-110889245986,entryNat% (Set00.value 0 true 8)),
  (-168379659507421,entryNat% (Set00.value 0 true 7)),
  (-223716428029321241,entryNat% (Set00.value 0 true 6)),
  (-254776481994552995729,entryNat% (Set00.value 0 true 5)),
  (-241790676517406758128689,entryNat% (Set00.value 0 true 4)),
  (-183573399846207601732260344,entryNat% (Set00.value 0 true 3)),
  (-104530063823623820802454318024,entryNat% (Set00.value 0 true 2)),
  (-39680891502163162477781580574420,entryNat% (Set00.value 0 true 1)),
  (-7524151869410272290299013781325,entryNat% (Set00.value 0 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_0]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P008
