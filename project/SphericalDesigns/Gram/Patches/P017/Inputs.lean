import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P017
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨135,wideNat% "AAACAAAAAAAB",#[
  Patch.decode (wideNat% "gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf////////////hv1uCmMLiCPxFwSOK1af///////////////////////////////f///////////////////////////////f///////////////////////////////f//////////////////////////////sf////////////////////////////2Fff//////////////////////////7Z+f2f////////////////////////+FYE6BFf///////////////////////SiqBBllSf/////////////////////xQR5m1TLiRf///////////////////75nIqUovS1zzf//////////////////DNJRo3riiDSoAf////////////////0uzPmLtFzQMrp5hf//////////////+bvX3o0XQRjnbNZUMf/////////////2tUJ2J0H+W4gb5yuoHf/////////////+PPOZ7a07s5YXerDT2gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf////////////hx+n357KxwdpI+UKAAAf///////////////////////////////f///////////////////////////////f///////////////////////////////f//////////////////////////////sf////////////////////////////2G1f//////////////////////////7amEMf////////////////////////+FolCO7f///////////////////////SoxienkSf/////////////////////xSQ5oreyx1f///////////////////76KcjGUKVos3f//////////////////DVU4m5e4q1raGf////////////////0wUTG3wENuynmOZf//////////////+b83YdEbLQi7sJEPAf/////////////2ukLuKekmgK/nTDHWdgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f////////////h5/nwoOvl6E8TRHob/jf////////////s3U4SyQ3MBQU/krAAAAgAAAAAAAAAAAAAAAAAAAAaR/cvrJ0lPfgAAAAAAAAAAAAAAAAAAAOX/3osUnBZO0gAAAAAAAAAAAAAAAAAACiIFxr7bt75NwgAAAAAAAAAAAAAAAAABMwThrZ6vD7amAgAAAAAAAAAAAAAAAAALJfFhRwulSBk/9gAAAAAAAAAAAAAAAAEZDMcj3JfL7D6O5gAAAAAAAAAAAAAAAAgj+cDa98/lZzmP9gAAAAAAAAAAAAAAAKFbxD6zRUgTQjkPIgAAAAAAAAAAAAAAA4YzkpfTTyUVT2QragAAAAAAAAAAAAAAMlE/pVIvAC4RxabqCgAAAAAAAAAAAAAAvX3G6KaK/B/3OtsjXgAAAAAAAAAAAAAGgAcjvOLvyJnrmMdR7gAAAAAAAAAAAAAMNjQ8ukMRPIZIM9HHqgAAAAAAAAAAAAArsrJbeXIXM8j2rhAH1gAAAAAAAAAAAAAAqlK3DdnAsodZs6XRJf////////////h7dqFqc2/8QyMQ2q0Def////////////s0hb6Rc9Hn4jo4PAAAAgAAAAAAAAAAAAAAAAAAAAa8RVOlF/h0ogAAAAAAAAAAAAAAAAAAAOjQy6Hjhu3HtgAAAAAAAAAAAAAAAAAACmOAGd7o7MXsMgAAAAAAAAAAAAAAAAABNqb6ZZy5UxYX8gAAAAAAAAAAAAAAAAALbYbbjjYEOXOBDgAAAAAAAAAAAAAAAAEcOrIi9CD5rF1kmgAAAAAAAAAAAAAAAAhXGZpKfRpqnKvC7gAAAAAAAAAAAAAAAKMPEUYA2vKFjRp9IgAAAAAAAAAAAAAAA5tKaVbqQgyGOExGLgAAAAAAAAAAAAAAMsbmTa1YQ+mEWHZDTgAAAAAAAAAAAAAAwXxhGmBYZ7eWIL0TBgAAAAAAAAAAAAAGibGSU4bbWCRWmzG/vgAAAAAAAAAAAAAMZZ8RviNWX5CL1burogAAAAAAAAAAAAArXKerF5Imb4lMW6lQ1gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_6 : List Patch.Pair := [
  (-9758559902018731586755599019589410,entryNat% (Set01.value 2 false 16)),
  (-6224050667419200000000000000000000,entryNat% (Set01.value 2 false 15)),
  (31061701465829416232,entryNat% (Set01.value 2 false 14)),
  (1073672480519842656749,entryNat% (Set01.value 2 false 13)),
  (12264780786499239115532,entryNat% (Set01.value 2 false 12)),
  (366753453051406927103484,entryNat% (Set01.value 2 false 11)),
  (3453852411685380525187139,entryNat% (Set01.value 2 false 10)),
  (85903029016420148414208294,entryNat% (Set01.value 2 false 9)),
  (645294382551341939122958523,entryNat% (Set01.value 2 false 8)),
  (12616068014934346945932992328,entryNat% (Set01.value 2 false 7)),
  (71436155506883435191904440715,entryNat% (Set01.value 2 false 6)),
  (1005741144354055164390681710803,entryNat% (Set01.value 2 false 5)),
  (3832382224208538202711513842881,entryNat% (Set01.value 2 false 4)),
  (33150917907679091453481775296495,entryNat% (Set01.value 2 false 3)),
  (62860047305990690534722724883176,entryNat% (Set01.value 2 false 2)),
  (219871123685649972335106025215029,entryNat% (Set01.value 2 false 1)),
  (0,entryNat% (Set01.value 2 false 0))]
noncomputable def input0_0 : List Patch.Pair := [
  (0,entryNat% (Set00.value 0 false 16)),
  (-9806654138667750000000000000000000,entryNat% (Set00.value 0 false 15)),
  (-1,entryNat% (Set00.value 0 false 14)),
  (-1,entryNat% (Set00.value 0 false 13)),
  (-1,entryNat% (Set00.value 0 false 12)),
  (-20,entryNat% (Set00.value 0 false 11)),
  (-40523,entryNat% (Set00.value 0 false 10)),
  (-76914420,entryNat% (Set00.value 0 false 9)),
  (-131389447237,entryNat% (Set00.value 0 false 8)),
  (-199508168640238,entryNat% (Set00.value 0 false 7)),
  (-265075098627920779,entryNat% (Set00.value 0 false 6)),
  (-301877254556958160073,entryNat% (Set00.value 0 false 5)),
  (-286490750767587889072506,entryNat% (Set00.value 0 false 4)),
  (-217510790326575976291605607,entryNat% (Set00.value 0 false 3)),
  (-123854636969254517411923344448,entryNat% (Set00.value 0 false 2)),
  (-47016735968988092203296433080931,entryNat% (Set00.value 0 false 1)),
  (0,entryNat% (Set00.value 0 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_6,input0_0]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_6 : List Patch.Pair := [
  (-9766010232045348960488052869709853,entryNat% (Set01.value 2 true 16)),
  (-6209833689864000000000000000000000,entryNat% (Set01.value 2 true 15)),
  (30300063239425381343,entryNat% (Set01.value 2 true 14)),
  (1060685429931155755956,entryNat% (Set01.value 2 true 13)),
  (11962817589267261264752,entryNat% (Set01.value 2 true 12)),
  (362464139761395035908480,entryNat% (Set01.value 2 true 11)),
  (3369341062633252832301053,entryNat% (Set01.value 2 true 10)),
  (84942124298920772584317881,entryNat% (Set01.value 2 true 9)),
  (629842977266169417126798333,entryNat% (Set01.value 2 true 8)),
  (12484506392817018173444211656,entryNat% (Set01.value 2 true 7)),
  (69804456585461220453656365786,entryNat% (Set01.value 2 true 6)),
  (996638338635467749247800687234,entryNat% (Set01.value 2 true 5)),
  (3753262201849277523039635294423,entryNat% (Set01.value 2 true 4)),
  (32959468005799858713129636713595,entryNat% (Set01.value 2 true 3)),
  (61920850663811886455169255502314,entryNat% (Set01.value 2 true 2)),
  (221575356200517402456837247468021,entryNat% (Set01.value 2 true 1)),
  (3373596674265717553599426950217,entryNat% (Set01.value 2 true 0))]
noncomputable def input1_0 : List Patch.Pair := [
  (0,entryNat% (Set00.value 0 true 16)),
  (-9817500762485317457072585508868774,entryNat% (Set00.value 0 true 15)),
  (-1,entryNat% (Set00.value 0 true 14)),
  (-1,entryNat% (Set00.value 0 true 13)),
  (-1,entryNat% (Set00.value 0 true 12)),
  (-20,entryNat% (Set00.value 0 true 11)),
  (-40609,entryNat% (Set00.value 0 true 10)),
  (-77076490,entryNat% (Set00.value 0 true 9)),
  (-131666304955,entryNat% (Set00.value 0 true 8)),
  (-199928562951854,entryNat% (Set00.value 0 true 7)),
  (-265633652517586799,entryNat% (Set00.value 0 true 6)),
  (-302513356233831129869,entryNat% (Set00.value 0 true 5)),
  (-287094430721015695988224,entryNat% (Set00.value 0 true 4)),
  (-217969118923302346620494239,entryNat% (Set00.value 0 true 3)),
  (-124115617686003982664456628980,entryNat% (Set00.value 0 true 2)),
  (-47115807443037569061198346130937,entryNat% (Set00.value 0 true 1)),
  (-8933934627753511897590922464010,entryNat% (Set00.value 0 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_6,input1_0]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P017
