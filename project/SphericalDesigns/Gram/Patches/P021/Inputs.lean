import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P021
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨180,wideNat% "AQAAAAAAAAAAAAAA",#[
  Patch.decode (wideNat% "f////////////XjH5dfnkagRCWYZQWdof////////////gtVOjKzVY3ZRQuFgAAAgAAAAAAAAAAAAAAAAAAAADd7oHyWj2vif///////////////////6GsFrbjky2nOgAAAAAAAAAAAAAAAAAABSUBAFYNyHhVif//////////////////MwQy982beV3MZgAAAAAAAAAAAAAAAAALlAa7fn3n74xF+f////////////////7d6evU6kUpJQs6VgAAAAAAAAAAAAAAAA66do1tTVRVschwcf///////////////wPm2bDycCU0d2qPwgAAAAAAAAAAAAAACoAOPgl2QzAMDZ6Z/f//////////////izhBPPSPXiwppZeUEgAAAAAAAAAAAAADmyl93d+4QZkunniiRf/////////////sABkgRmVyEzhUkQ+ZagAAAAAAAAAAAABjpQZhN4O0VLyEclUNcgAAAAAAAAAAAAAuXjItAjH8+65ESgHtqf/////////////+OHShCMO/9U6CCvok8f////////////Xw0Qf9bYPzEbnSOpJfRf////////////gofnvQhWXle/4ezgAAAgAAAAAAAAAAAAAAAAAAAAFUXZGGE2qSxf///////////////////6wH2xza40U2BgAAAAAAAAAAAAAAAAAABdt6nFIUMPZvef//////////////////QY5zj8Wpl9HEtgAAAAAAAAAAAAAAAAAMXONPf3n7xQuqzf////////////////7sV7qx2qRfltAocgAAAAAAAAAAAAAAAA9OFzDsseV1iW3PAf///////////////w0+9tbvZgsgGQGxsgAAAAAAAAAAAAAACsF4AZZtQAQRZuLxhf//////////////jqa9GRV7rCpVi2QG1gAAAAAAAAAAAAADqdcUUZZ8y1b5+RI5Sf/////////////shOEbFJZXxZfEFG8EygAAAAAAAAAAAABkyjwoPBvyY/Zsw/FDhgAAAAAAAAAAAAAvp9eNbuBimDwcJ3qj+gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_11 : List Patch.Pair := [
  (-13057731495067687167130805168990255,entryNat% (Set02.value 3 false 16)),
  (-10179264354228256000000000000000000,entryNat% (Set02.value 3 false 15)),
  (6131479787691746481,entryNat% (Set02.value 3 false 14)),
  (-387240106071748948607,entryNat% (Set02.value 3 false 13)),
  (6915126098326571555806,entryNat% (Set02.value 3 false 12)),
  (-224836058369516815224531,entryNat% (Set02.value 3 false 11)),
  (3736440172783915703134899,entryNat% (Set02.value 3 false 10)),
  (-83312309104873465753368036,entryNat% (Set02.value 3 false 9)),
  (1184170219544651050801394624,entryNat% (Set02.value 3 false 8)),
  (-18782184579690559832386933652,entryNat% (Set02.value 3 false 7)),
  (213039327658441780061948918881,entryNat% (Set02.value 3 false 6)),
  (-2245101852390107199435771936331,entryNat% (Set02.value 3 false 5)),
  (18575838029195338726930074865234,entryNat% (Set02.value 3 false 4)),
  (-98780101938930729446144242630350,entryNat% (Set02.value 3 false 3)),
  (511065916733632005253701807395041,entryNat% (Set02.value 3 false 2)),
  (241642766192690574359701955193086,entryNat% (Set02.value 3 false 1)),
  (0,entryNat% (Set02.value 3 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_11]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_11 : List Patch.Pair := [
  (-13127163885746089980465910030178456,entryNat% (Set02.value 3 true 16)),
  (-10154734806192032000000000000000000,entryNat% (Set02.value 3 true 15)),
  (3997965551183817698,entryNat% (Set02.value 3 true 14)),
  (-435010096822463272498,entryNat% (Set02.value 3 true 13)),
  (6073608524321678824802,entryNat% (Set02.value 3 true 12)),
  (-242001917345473411714279,entryNat% (Set02.value 3 true 11)),
  (3499304611516109484659070,entryNat% (Set02.value 3 true 10)),
  (-87673187947585004287897963,entryNat% (Set02.value 3 true 9)),
  (1139552547014772262549199900,entryNat% (Set02.value 3 true 8)),
  (-19505156632166423532363144208,entryNat% (Set02.value 3 true 7)),
  (207978231080628622967571981951,entryNat% (Set02.value 3 true 6)),
  (-2313071246396832988595809295100,entryNat% (Set02.value 3 true 5)),
  (18285108762391501069884103469201,entryNat% (Set02.value 3 true 4)),
  (-101410103982431163064023185627558,entryNat% (Set02.value 3 true 3)),
  (505258293003598023153185818231644,entryNat% (Set02.value 3 true 2)),
  (235113454426709372481997971159914,entryNat% (Set02.value 3 true 1)),
  (-9022986791729606238476334888644,entryNat% (Set02.value 3 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_11]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P021
