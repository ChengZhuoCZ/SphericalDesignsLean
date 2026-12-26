import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P025
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨105,wideNat% "AAABAAAA",#[
  Patch.decode (wideNat% "gAAAAAAAAAAABgh1cMrQXvNnDrEYbvpRgAAAAAAAAAAACjvo4fQqDBOfbrdr8f0fgAAAAAAAAAAAAAAAAAABa5zApsu/WAjKgAAAAAAAAAAAAAAAAAAazehRaQbvxgWggAAAAAAAAAAAAAAAAAFufh4BZC+rwCKQgAAAAAAAAAAAAAAAABbxcO+6IciDtWb7gAAAAAAAAAAAAAAAAQSw0sQ65WP0R06mgAAAAAAAAAAAAAAADWLSd+1nz9gyr9GRgAAAAAAAAAAAAAAAeYBgNrX27S4qchvqgAAAAAAAAAAAAAAE2oxRCGOGmU8isiF+gAAAAAAAAAAAAAAhFXW8BJCi0HwmVQ5sgAAAAAAAAAAAAADweci34gG76PdsUVc7gAAAAAAAAAAAAARNYtGjYwv3DHBnupyRgAAAAAAAAAAAABJgSyh0zw38tThWjLuKgAAAAAAAAAAAACtkOaZGz8yvEy2QWHaWgAAAAAAAAAAAADX9UOD3WrwrkWoVad5FgAAAAAAAAAAAAAP3g/Fp8lnMYIhVAZm5gAAAAAAAAAAABgKGBtf6RFpSRgRTGvFBgAAAAAAAAAAACjVfqSVnAJtImIangAAAgAAAAAAAAAAAAAAAAAABaI2KesL8K4LfgAAAAAAAAAAAAAAAAAAamTIU5Df3LVJKgAAAAAAAAAAAAAAAAAFrKkwor057MEXkgAAAAAAAAAAAAAAAABbAfA+LYDAv+DfAgAAAAAAAAAAAAAAAAQIU0zmW0FCrbto1gAAAAAAAAAAAAAAADUL44KptaBS9KJiHgAAAAAAAAAAAAAAAeB23NJqzocDuthrqgAAAAAAAAAAAAAAEzRgHM0LtZ+u+84oMgAAAAAAAAAAAAAAgoUxlx+WUP4YG/14agAAAAAAAAAAAAADtMW41smch3Cy0kuWGgAAAAAAAAAAAAAQ5OHXje+AiSqkLPCiZgAAAAAAAAAAAABH/3s55P0DgNpAgkWcXgAAAAAAAAAAAACoClLJkfCW0N2LQRECIgAAAAAAAAAAAADK5On0PG3GpPl59OR0LgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_3 : List Patch.Pair := [
  (31204964662204143186139911722561857,entryNat% (Set00.value 3 false 16)),
  (53005515317964000000000000000000000,entryNat% (Set00.value 3 false 15)),
  (6651026965819445445343,entryNat% (Set00.value 3 false 14)),
  (125607489158018788840010,entryNat% (Set00.value 3 false 13)),
  (1714999284361674573759972,entryNat% (Set00.value 3 false 12)),
  (27505350912592646120159168,entryNat% (Set00.value 3 false 11)),
  (312001205202964424254478901,entryNat% (Set00.value 3 false 10)),
  (4104269523011061799096719495,entryNat% (Set00.value 3 false 9)),
  (37174125190774720823693810410,entryNat% (Set00.value 3 false 8)),
  (380386125292275793447854770700,entryNat% (Set00.value 3 false 7)),
  (2585220646046445828553855426074,entryNat% (Set00.value 3 false 6)),
  (18792372516778427027402848920966,entryNat% (Set00.value 3 false 5)),
  (85663117357052930859862379473049,entryNat% (Set00.value 3 false 4)),
  (365073099986688146612600502839063,entryNat% (Set00.value 3 false 3)),
  (852065679123174898364613264687240,entryNat% (Set00.value 3 false 2)),
  (1028795791565361262973808805485835,entryNat% (Set00.value 3 false 1)),
  (0,entryNat% (Set00.value 3 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_3]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_3 : List Patch.Pair := [
  (31325345030560467376259033595837009,entryNat% (Set00.value 3 true 16)),
  (53138081614970706122429486718909727,entryNat% (Set00.value 3 true 15)),
  (6707463310016031230154,entryNat% (Set00.value 3 true 14)),
  (126579851366489659934112,entryNat% (Set00.value 3 true 13)),
  (1730712584603029574001296,entryNat% (Set00.value 3 true 12)),
  (27736541663386147629655803,entryNat% (Set00.value 3 true 11)),
  (315155737556910319532986022,entryNat% (Set00.value 3 true 10)),
  (4142773767230537186535264657,entryNat% (Set00.value 3 true 9)),
  (37602883049711889463989378026,entryNat% (Set00.value 3 true 8)),
  (384550014479287276493373317502,entryNat% (Set00.value 3 true 7)),
  (2621170880386974176151076146796,entryNat% (Set00.value 3 true 6)),
  (19052449343137902176968675252027,entryNat% (Set00.value 3 true 5)),
  (87260789896236653507304427789457,entryNat% (Set00.value 3 true 4)),
  (372712536751482825421159010188170,entryNat% (Set00.value 3 true 3)),
  (880084270870093013538970634057366,entryNat% (Set00.value 3 true 2)),
  (1095037464877914998489228222520901,entryNat% (Set00.value 3 true 1)),
  (80457419339706489407134901574073,entryNat% (Set00.value 3 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_3]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P025
