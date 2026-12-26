import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P009
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨105,wideNat% "AAABAAAA",#[
  Patch.decode (wideNat% "f////////////jMxIduAkYjRNVAvtNNef////////////0wW+z87aVq32XwBAAAAgAAAAAAAAAAAAAAAAAAACDYbJKNw09g9gAAAAAAAAAAAAAAAAAABSZqh+0+ZHHxJgAAAAAAAAAAAAAAAAAAICV8WS/OnKpTBgAAAAAAAAAAAAAAAAAEeQjbR6cQdTzPHgAAAAAAAAAAAAAAAAAWKF0MSG7um9ljCgAAAAAAAAAAAAAAAAKnJqxJY+CtHie0jgAAAAAAAAAAAAAAAAn8Z+kFoCRjVuxJLgAAAAAAAAAAAAAAAPswBCSgfvYFrh+NYgAAAAAAAAAAAAAAAp/JPSFEZZ3e99iQbgAAAAAAAAAAAAAAMfGb3sWnJzuNBrqjvgAAAAAAAAAAAAAAVDyAU4wZXx0cIbxAQgAAAAAAAAAAAAAEAV+9Gaga3ieDjHtX0gAAAAAAAAAAAAADN7kWMpRj0llCU4eL4gAAAAAAAAAAAAAOaK8yw7UgsGTComV7OgAAAAAAAAAAAAAAjr9YKh+l1HpWYr1A0f////////////jNBgceUOfdLJP78hXxIf////////////0uiVQsf9i+nz4y+AAAAgAAAAAAAAAAAAAAAAAAACGeUgwY3+nmugAAAAAAAAAAAAAAAAAABS0XMfTGstNslgAAAAAAAAAAAAAAAAAAIOcLGclFB7TzXgAAAAAAAAAAAAAAAAAEff5KmZouTQ9nTgAAAAAAAAAAAAAAAAAWq2ObDVRkNvYKhgAAAAAAAAAAAAAAAAKpb7ATZ/1pMwvgngAAAAAAAAAAAAAAAAo0WJFX4uo2eRexrgAAAAAAAAAAAAAAAPuupIst61FA4HOLngAAAAAAAAAAAAAAAqyC9n8qmViVN47GDgAAAAAAAAAAAAAAMe0Ce7PZRWO/V7oUWgAAAAAAAAAAAAAAVTRyTZ5MpvSKGrJY5gAAAAAAAAAAAAAD+8948sLpEG0aF3mHAgAAAAAAAAAAAAADLEgkRMBZb6kNDSdqvgAAAAAAAAAAAAAOAMegybxR1FpqrtubCgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_3 : List Patch.Pair := [
  (-9345000831877508303417094088328120,entryNat% (Set00.value 3 false 16)),
  (-3658254856258688000000000000000000,entryNat% (Set00.value 3 false 15)),
  (155037687134868371886,entryNat% (Set00.value 3 false 14)),
  (6110901820934031989541,entryNat% (Set00.value 3 false 13)),
  (38844431306140676865239,entryNat% (Set00.value 3 false 12)),
  (1357672484327274618018259,entryNat% (Set00.value 3 false 11)),
  (6851432525108722098078369,entryNat% (Set00.value 3 false 10)),
  (205951478465620702266587175,entryNat% (Set00.value 3 false 9)),
  (789533122548669041678347371,entryNat% (Set00.value 3 false 8)),
  (19472966898320000571020206823,entryNat% (Set00.value 3 false 7)),
  (52961517780577698528308212099,entryNat% (Set00.value 3 false 6)),
  (988882728136737791035808056598,entryNat% (Set00.value 3 false 5)),
  (1687656304577235705556659639865,entryNat% (Set00.value 3 false 4)),
  (20199426804143720860067842384320,entryNat% (Set00.value 3 false 3)),
  (16088898682072106337577395149487,entryNat% (Set00.value 3 false 2)),
  (71003879087219629831122041890498,entryNat% (Set00.value 3 false 1)),
  (0,entryNat% (Set00.value 3 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_3]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_3 : List Patch.Pair := [
  (-9346298168952994966488861733760162,entryNat% (Set00.value 3 true 16)),
  (-3649012951901632000000000000000000,entryNat% (Set00.value 3 true 15)),
  (151472702776486910013,entryNat% (Set00.value 3 true 14)),
  (6080121263522823568457,entryNat% (Set00.value 3 true 13)),
  (37951804307013492184257,entryNat% (Set00.value 3 true 12)),
  (1351818249404960056751047,entryNat% (Set00.value 3 true 11)),
  (6696744780778695128668354,entryNat% (Set00.value 3 true 10)),
  (205260814893245088947367203,entryNat% (Set00.value 3 true 9)),
  (772626274294865223468388939,entryNat% (Set00.value 3 true 8)),
  (19434696367403195994955309912,entryNat% (Set00.value 3 true 7)),
  (51976931089472902501852652571,entryNat% (Set00.value 3 true 6)),
  (989238571519837352988934842607,entryNat% (Set00.value 3 true 5)),
  (1668472472208296548748957257744,entryNat% (Set00.value 3 true 4)),
  (20309624065298508021071381190132,entryNat% (Set00.value 3 true 3)),
  (16315514827820041343782535422712,entryNat% (Set00.value 3 true 2)),
  (73061921149954818373447533027022,entryNat% (Set00.value 3 true 1)),
  (2827404324574182397702476615732,entryNat% (Set00.value 3 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_3]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P009
