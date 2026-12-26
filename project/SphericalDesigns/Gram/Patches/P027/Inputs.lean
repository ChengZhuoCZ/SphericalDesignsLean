import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P027
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨244,wideNat% "AAIAAAAAAAAAAAAAAAAAAQAAAAAA",#[
  Patch.decode (wideNat% "f////////////Snj064XdrX9rCISmE9Bf///////////74ue4oZsPut9qR5oOvKof////////////////////pwfxgRKQnnwf///////////////////1pwuzkUEZzDIf//////////////////8TQkeGoWZR0MRf/////////////////+imSu+CD50MPDLf/////////////////j8vueJD7Hx6+5Ef////////////////29ozl9TG5y7PEWBf///////////////9zFw5PN0U8H+shqwf///////////////c/pviPW5QvAa+8nsf//////////////5dXekM7Dv6Snn6fu7f/////////////+3NCzCPNmuJjqvl4evf/////////////2mVEZeFfbsgOt5whfJf/////////////ELwqblqFXLF1N/SEaSf////////////73kfj0PmcwlwyugyVrRf////////////5FEnewMwud72Phn4kLvf/////////////tVMIPi2m5BH4yS5Nc6f////////////S3NiigFUwKUAybWDOKwf///////////75NLaGYmghHQsTJrIAAAf////////////////////p5OTdIlzj8+f///////////////////1tinC4GE1DW/f//////////////////8Uv32bNmgTLbFf/////////////////+jJccuIAOWbpxbf/////////////////kIbujfN53dYwJXf////////////////3BMbVuofqjiTZs4f///////////////90DdwEGaDXlAtdXTf///////////////dOb1OcK88avIyP+/f//////////////5gd5N+PGs1TwVsO9pf/////////////+3vxRebEs5Z0Zvi6a1f/////////////2rfBwUIOySEn9i5re5f/////////////Ewg2UdwZNbGxXVhEbGf////////////76yVSbKTtoi9lAYXDxLf////////////5PhBKcPT7DQGqkz4RLwgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f////////////Agvig+taaHghTEvzKAkf////////////LlyJVs/bXdAaAUYQAAAgAAAAAAAAAAAAAAAAAAAAERJkIM7tr/JgAAAAAAAAAAAAAAAAAAALT8dLfI6tuQzgAAAAAAAAAAAAAAAAAAAiWgChRqellaWgAAAAAAAAAAAAAAAAABAroO08fhgtZllgAAAAAAAAAAAAAAAAAEAK+YDhndUB0C3gAAAAAAAAAAAAAAAADwpIX7sdgY9w3SKgAAAAAAAAAAAAAAAAW6hyuwymwxAAu10gAAAAAAAAAAAAAAAH7xL7WoRweBRTDaHgAAAAAAAAAAAAAABQhzv/MAPpKDzfzp0gAAAAAAAAAAAAAAHh2xg0ghAj/y+wjFugAAAAAAAAAAAAACHdGbZco1JwfyKMgNygAAAAAAAAAAAAADIv172ZvBtfUIrpXPigAAAAAAAAAAAABD/tAedbabwQW0puZ5egAAAAAAAAAAAACeEbize5alyMjBxc+Zwf//////////////aW9+QPc+Z62VIk9yof////////////A3P3JGFUxQrcBxiEv9cf////////////Ld6PVSKsnZp3RUawAAAgAAAAAAAAAAAAAAAAAAAAGQdQ3eBwh1+gAAAAAAAAAAAAAAAAAAAL6lhxeaDofd0gAAAAAAAAAAAAAAAAAAAwMcBrVaVEf4AgAAAAAAAAAAAAAAAAABES0if9+GVXGLBgAAAAAAAAAAAAAAAAAFE4GRyo2fBybuagAAAAAAAAAAAAAAAAD/zQAYeA3C04nMTgAAAAAAAAAAAAAAAAac1OTXUBOTPdx2bgAAAAAAAAAAAAAAAIkxSs7nw57B2xvR3gAAAAAAAAAAAAAABXcUPmvM+6QEQo4BhgAAAAAAAAAAAAAAIfVngjpN43f1EY5T9gAAAAAAAAAAAAACODNRT2IVLYhSDW44sgAAAAAAAAAAAAADs7MV0sbnHHAdNASKIgAAAAAAAAAAAABF9sK1CufbpGConclh2gAAAAAAAAAAAACez22hYOG4UZiONMcwrgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_19 : List Patch.Pair := [
  (-20489047617025374265334104998084772,entryNat% (Set04.value 3 false 16)),
  (-17047821660053968000000000000000000,entryNat% (Set04.value 3 false 15)),
  (7213996358674554238,entryNat% (Set04.value 3 false 14)),
  (879202225523341260660,entryNat% (Set04.value 3 false 13)),
  (3556114795428138057216,entryNat% (Set04.value 3 false 12)),
  (322509659814504364270273,entryNat% (Set04.value 3 false 11)),
  (1534186049149493154790298,entryNat% (Set04.value 3 false 10)),
  (77311042723473275339567891,entryNat% (Set04.value 3 false 9)),
  (511626962463722993394064795,entryNat% (Set04.value 3 false 8)),
  (10614759245633692295357723767,entryNat% (Set04.value 3 false 7)),
  (108248500507937044318870798433,entryNat% (Set04.value 3 false 6)),
  (672619581179884845003406808317,entryNat% (Set04.value 3 false 5)),
  (11254369585367670057065332313644,entryNat% (Set04.value 3 false 4)),
  (18771123525143657603403337507464,entryNat% (Set04.value 3 false 3)),
  (354759162397363416770644135794806,entryNat% (Set04.value 3 false 2)),
  (805263718994513777692475162479659,entryNat% (Set04.value 3 false 1)),
  (0,entryNat% (Set04.value 3 false 0))]
noncomputable def input0_5 : List Patch.Pair := [
  (-14647897612811202299153119079243088,entryNat% (Set01.value 1 false 16)),
  (-85281557961233400000000000000000000,entryNat% (Set01.value 1 false 15)),
  (-25486347676270313666,entryNat% (Set01.value 1 false 14)),
  (-759151791811590867521,entryNat% (Set01.value 1 false 13)),
  (-17358532983616577947963,entryNat% (Set01.value 1 false 12)),
  (-438483200931887494292389,entryNat% (Set01.value 1 false 11)),
  (-8422655883399451241151913,entryNat% (Set01.value 1 false 10)),
  (-173724400872036356425147592,entryNat% (Set01.value 1 false 9)),
  (-2706946646442087434209077805,entryNat% (Set01.value 1 false 8)),
  (-43048690391191873387675189313,entryNat% (Set01.value 1 false 7)),
  (-514404821586516162056702333079,entryNat% (Set01.value 1 false 6)),
  (-5724519602248909216732765509963,entryNat% (Set01.value 1 false 5)),
  (-47260802934820341369577483618375,entryNat% (Set01.value 1 false 4)),
  (-300392527475776523153396366817594,entryNat% (Set01.value 1 false 3)),
  (-1324510067793082642228226495333301,entryNat% (Set01.value 1 false 2)),
  (-2192954870329365908490828340194576,entryNat% (Set01.value 1 false 1)),
  (0,entryNat% (Set01.value 1 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_19,input0_5]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_19 : List Patch.Pair := [
  (-20603161705787766112890919784243164,entryNat% (Set04.value 3 true 16)),
  (-17007898085679984000000000000000000,entryNat% (Set04.value 3 true 15)),
  (4920622961195925449,entryNat% (Set04.value 3 true 14)),
  (834651325034034291763,entryNat% (Set04.value 3 true 13)),
  (2534698637177482794646,entryNat% (Set04.value 3 true 12)),
  (305450678848846608832869,entryNat% (Set04.value 3 true 11)),
  (1209735603848699407974583,entryNat% (Set04.value 3 true 10)),
  (72729784091044550812071050,entryNat% (Set04.value 3 true 9)),
  (443230894244835598853664116,entryNat% (Set04.value 3 true 8)),
  (9821671915556911319672960647,entryNat% (Set04.value 3 true 7)),
  (99689156393430695357404101236,entryNat% (Set04.value 3 true 6)),
  (596508635135843571814975549806,entryNat% (Set04.value 3 true 5)),
  (10731826537865198784115270353778,entryNat% (Set04.value 3 true 4)),
  (15904858942356835524493460206562,entryNat% (Set04.value 3 true 3)),
  (344777451607246974385394864987742,entryNat% (Set04.value 3 true 2)),
  (801506189590716323564198137423472,entryNat% (Set04.value 3 true 1)),
  (-2982236768029544196812032451416,entryNat% (Set04.value 3 true 0))]
noncomputable def input1_5 : List Patch.Pair := [
  (-14727261477163057218087287999934655,entryNat% (Set01.value 1 true 16)),
  (-85437203504387778031216737772703064,entryNat% (Set01.value 1 true 15)),
  (-25643560031496275472,entryNat% (Set01.value 1 true 14)),
  (-763509091781133782840,entryNat% (Set01.value 1 true 13)),
  (-17468409646046198152431,entryNat% (Set01.value 1 true 12)),
  (-441076945580615552405301,entryNat% (Set01.value 1 true 11)),
  (-8477848637976326475878844,entryNat% (Set01.value 1 true 10)),
  (-174799310831759386422262399,entryNat% (Set01.value 1 true 9)),
  (-2725594594784520041738921296,entryNat% (Set01.value 1 true 8)),
  (-43334628220762947832403736084,entryNat% (Set01.value 1 true 7)),
  (-518242753856582045424913089605,entryNat% (Set01.value 1 true 6)),
  (-5767508533032935819351914215505,entryNat% (Set01.value 1 true 5)),
  (-47669272023647141468227113969719,entryNat% (Set01.value 1 true 4)),
  (-303304392408999592031811337173358,entryNat% (Set01.value 1 true 3)),
  (-1340818353462024603997426572240175,entryNat% (Set01.value 1 true 2)),
  (-2245911076441066315564567184129297,entryNat% (Set01.value 1 true 1)),
  (-94662639483507929342049565485254,entryNat% (Set01.value 1 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_19,input1_5]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P027
