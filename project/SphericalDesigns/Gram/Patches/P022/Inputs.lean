import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P022
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨93,wideNat% "AQAA",#[
  Patch.decode (wideNat% "gAAAAAAAAAAAAd5ZIYad/GD77aVeP+5/gAAAAAAAAAAABx8IZODCliKkCJHlWhRsgAAAAAAAAAAAAAAAAAAAAN1dSWCXsLwFgAAAAAAAAAAAAAAAAAAAGap74zaR/A6VgAAAAAAAAAAAAAAAAAAB+LXMV5WCrxrugAAAAAAAAAAAAAAAAAAxwRLFFUFyjgLVgAAAAAAAAAAAAAAAAAMsiOzHZiallt+ggAAAAAAAAAAAAAAAAEHGOHrqYRObMUVGgAAAAAAAAAAAAAAAA1mRdEpaFEqGvqhwgAAAAAAAAAAAAAAANhDrkotic5XCQdDDgAAAAAAAAAAAAAACEQjk5fEgEbasjFbHgAAAAAAAAAAAAAAXvB9mdH73kz3EdmVrgAAAAAAAAAAAAACb6MYSobbBUG09SUGxgAAAAAAAAAAAAAQeJWmRQyIWnVeIh3KVgAAAAAAAAAAAAA3ojqFLrN97No4RVGpTgAAAAAAAAAAAABuT4lxSILja3ATOlRPlgAAAAAAAAAAAAAJnlZZWv7Z3ykd4+brlgAAAAAAAAAAAAdw6qf9OjvVw0cknMdgBgAAAAAAAAAAABxuPI76T+zqMxEztgAAAgAAAAAAAAAAAAAAAAAAAANuyFcuY2a9PgAAAAAAAAAAAAAAAAAAAGX9q1gVyDuT0gAAAAAAAAAAAAAAAAAAB9KB9Kflh7EO2gAAAAAAAAAAAAAAAAAAxZyDtZy1+XgGngAAAAAAAAAAAAAAAAAMlVY0vVqW7/KcbgAAAAAAAAAAAAAAAAEFCuTqPmxDuDrqsgAAAAAAAAAAAAAAAA1D6L98cor3kSvWGgAAAAAAAAAAAAAAANZQ4LLABk0G6q6BPgAAAAAAAAAAAAAACCrgDULtzU2jVTuDVgAAAAAAAAAAAAAAXd+zY2RjtVoLp5QtCgAAAAAAAAAAAAACZc8c7qtMxKmNZ/l58gAAAAAAAAAAAAAQMpcJ19x5HDBvarFswgAAAAAAAAAAAAA2IP6t1XqWJbdmijZOvgAAAAAAAAAAAABpB1KApg/ykinx8s62IgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_2 : List Patch.Pair := [
  (9659074816377747971615068842481665,entryNat% (Set00.value 2 false 16)),
  (36905043758652000000000000000000000,entryNat% (Set00.value 2 false 15)),
  (15830739604347662159,entryNat% (Set00.value 2 false 14)),
  (470349987951963727092,entryNat% (Set00.value 2 false 13)),
  (9234936482423999579062,entryNat% (Set00.value 2 false 12)),
  (233298344966228484686247,entryNat% (Set00.value 2 false 11)),
  (3803083165401682785642267,entryNat% (Set00.value 2 false 10)),
  (78895271330235802092223148,entryNat% (Set00.value 2 false 9)),
  (1026350569727798122071651718,entryNat% (Set00.value 2 false 8)),
  (16581891818696613639788142671,entryNat% (Set00.value 2 false 7)),
  (161773633133897423565316088021,entryNat% (Set00.value 2 false 6)),
  (1859362784526148831099989855042,entryNat% (Set00.value 2 false 5)),
  (12157740498820788618983093722748,entryNat% (Set00.value 2 false 4)),
  (82131676480082786929124020345648,entryNat% (Set00.value 2 false 3)),
  (274466059785608364889501537768367,entryNat% (Set00.value 2 false 2)),
  (532558284704635630560618912918920,entryNat% (Set00.value 2 false 1)),
  (0,entryNat% (Set00.value 2 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_2]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_2 : List Patch.Pair := [
  (9702053472756719027197839262346879,entryNat% (Set00.value 2 true 16)),
  (36975497752976383631157678843761772,entryNat% (Set00.value 2 true 15)),
  (15950986134426795013,entryNat% (Set00.value 2 true 14)),
  (473453264074838904469,entryNat% (Set00.value 2 true 13)),
  (9310258954865382202094,entryNat% (Set00.value 2 true 12)),
  (234957531777472492602069,entryNat% (Set00.value 2 true 11)),
  (3837087403002205901873056,entryNat% (Set00.value 2 true 10)),
  (79516248713225567856575814,entryNat% (Set00.value 2 true 9)),
  (1036736315729682868618569840,entryNat% (Set00.value 2 true 8)),
  (16732645802858294112189272259,entryNat% (Set00.value 2 true 7)),
  (163728322543285852386074842823,entryNat% (Set00.value 2 true 6)),
  (1880468880205253199391830205803,entryNat% (Set00.value 2 true 5)),
  (12352405167287499462256422896049,entryNat% (Set00.value 2 true 4)),
  (83518061858590589319884636123797,entryNat% (Set00.value 2 true 3)),
  (282096400416599060508850341046867,entryNat% (Set00.value 2 true 2)),
  (559341654409424655210673337603045,entryNat% (Set00.value 2 true 1)),
  (48771614961268884074559193070309,entryNat% (Set00.value 2 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_2]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P022
