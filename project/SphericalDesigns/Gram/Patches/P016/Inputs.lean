import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P016
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨79,wideNat% "AAIB",#[
  Patch.decode (wideNat% "gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAeQKR9Zz0d9wO6Ptx1KmgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAUgAAAAAAAAAAAAAAAAAAAAAAAAAAAAJ6hgAAAAAAAAAAAAAAAAAAAAAAAAAAEmBgKgAAAAAAAAAAAAAAAAAAAAAAAAB6n7F+7gAAAAAAAAAAAAAAAAAAAAAAAtdV++aaugAAAAAAAAAAAAAAAAAAAAAOvuGZKs0dvgAAAAAAAAAAAAAAAAAAAEGY3VrXQtKMNgAAAAAAAAAAAAAAAAAA8y2uXIUdd8tYAgAAAAAAAAAAAAAAAALRMwZ0S6MvzUWGfgAAAAAAAAAAAAAABkQoIXLovucYkymr0gAAAAAAAAAAAAAJSr2J2L4BpHfkGNRX5gAAAAAAAAAAAAABwwxmElLETGnohU8sKgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAeOBYIGE1OPiW3Br2AAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAUgAAAAAAAAAAAAAAAAAAAAAAAAAAAAJ5LgAAAAAAAAAAAAAAAAAAAAAAAAAAElZ70gAAAAAAAAAAAAAAAAAAAAAAAAB6Xa9xFgAAAAAAAAAAAAAAAAAAAAAAAtXOdhYbugAAAAAAAAAAAAAAAAAAAAAOtvGXUhNOLgAAAAAAAAAAAAAAAAAAAEF1jc5r1qXTJgAAAAAAAAAAAAAAAAAA8qrHZGhHVKUl6gAAAAAAAAAAAAAAAALPrs5IP7yRNYZxngAAAAAAAAAAAAAABkDIni7k0vdET27xAgAAAAAAAAAAAAAJRb0R1hbZf1AYs84pjgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f/////////////Hsn+XNEnVqrdEZVIz8f///////////+zwHSLdg8Wutq3m9Dxk+f/////////////////////////abBf/tf///////////////////////+5gpcwKPf//////////////////////+g9RAbpSJf/////////////////////9qaPKbCeJJf////////////////////9REmL9a0sLOf///////////////////8lJ0G6+xEdjaf//////////////////8i7wynO67oTzjf/////////////////82DD4SKYC3Lb/vf////////////////9QrK03T1U3XIAPXf///////////////+aaD/oRGyJbvCpgvf//////////////+2J2h+bo2hHC7uAdZf//////////////rNQWDAYPdV8sHVayJf/////////////1JA/IuPfI9bKbvqQlmf/////////////Yq7rrfhrtuvIBTdEHRf/////////////7hg5WLwnA7BXdiwKwif/////////////JBXigkfnMlOz0p1iolf///////////+z1XUwwpQ2UYpVw20AAAf/////////////////////////aql7Jnf///////////////////////+55/dzbkf//////////////////////+hk6GH6Uqf/////////////////////9rRlws3TS9f////////////////////9SNZ3CtSPSof///////////////////8mezQf2X9Tznf//////////////////8kWPhsmdMb9Pif/////////////////83YCp4gHS+wZcpf////////////////9RwT2LWbwi1uPwif///////////////+bK64OjxA1REHWDsf//////////////+2lfyEPNSXBV5WqWvf//////////////rZzv+LUcQ5ypoaY3Tf/////////////1NIgc+qGDb4dc3xS5gf/////////////ZUHL/kSMn7QvECj/eKgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_1 : List Patch.Pair := [
  (-278774763767402432730437031417307,entryNat% (Set00.value 1 false 16)),
  (-24717338754754860000000000000000000,entryNat% (Set00.value 1 false 15)),
  (-40087604633,entryNat% (Set00.value 1 false 14)),
  (-4816814786844,entryNat% (Set00.value 1 false 13)),
  (-415278137629398,entryNat% (Set00.value 1 false 12)),
  (-41862409826257731,entryNat% (Set00.value 1 false 11)),
  (-3130732432311389016,entryNat% (Set00.value 1 false 10)),
  (-250782028267763974937,entryNat% (Set00.value 1 false 9)),
  (-16207490810954447334430,entryNat% (Set00.value 1 false 8)),
  (-947421715288536867825879,entryNat% (Set00.value 1 false 7)),
  (-52662366602178516436321246,entryNat% (Set00.value 1 false 6)),
  (-1950323763836324276384997140,entryNat% (Set00.value 1 false 5)),
  (-90882273215799040286784838225,entryNat% (Set00.value 1 false 4)),
  (-1631841929848284305112002097709,entryNat% (Set00.value 1 false 3)),
  (-54736129048649239879734785659296,entryNat% (Set00.value 1 false 2)),
  (-196160032822169677857708286412918,entryNat% (Set00.value 1 false 1)),
  (0,entryNat% (Set00.value 1 false 0))]
noncomputable def input0_0 : List Patch.Pair := [
  (0,entryNat% (Set00.value 0 false 16)),
  (9806654138667750000000000000000000,entryNat% (Set00.value 0 false 15)),
  (1,entryNat% (Set00.value 0 false 14)),
  (1,entryNat% (Set00.value 0 false 13)),
  (1,entryNat% (Set00.value 0 false 12)),
  (20,entryNat% (Set00.value 0 false 11)),
  (40523,entryNat% (Set00.value 0 false 10)),
  (76914420,entryNat% (Set00.value 0 false 9)),
  (131389447237,entryNat% (Set00.value 0 false 8)),
  (199508168640238,entryNat% (Set00.value 0 false 7)),
  (265075098627920779,entryNat% (Set00.value 0 false 6)),
  (301877254556958160073,entryNat% (Set00.value 0 false 5)),
  (286490750767587889072506,entryNat% (Set00.value 0 false 4)),
  (217510790326575976291605607,entryNat% (Set00.value 0 false 3)),
  (123854636969254517411923344448,entryNat% (Set00.value 0 false 2)),
  (47016735968988092203296433080931,entryNat% (Set00.value 0 false 1)),
  (0,entryNat% (Set00.value 0 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_1,input0_0]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_1 : List Patch.Pair := [
  (-285488811772408755923556554732292,entryNat% (Set00.value 1 true 16)),
  (-24743962614705505333806882282858178,entryNat% (Set00.value 1 true 15)),
  (-40348811283,entryNat% (Set00.value 1 true 14)),
  (-4844027706737,entryNat% (Set00.value 1 true 13)),
  (-418002316127095,entryNat% (Set00.value 1 true 12)),
  (-42105855314107831,entryNat% (Set00.value 1 true 11)),
  (-3151225891622567218,entryNat% (Set00.value 1 true 10)),
  (-252313012782121232166,entryNat% (Set00.value 1 true 9)),
  (-16311807431255823139613,entryNat% (Set00.value 1 true 8)),
  (-953692195927771080441873,entryNat% (Set00.value 1 true 7)),
  (-52988875486224628127366185,entryNat% (Set00.value 1 true 6)),
  (-1965090057679610180365805521,entryNat% (Set00.value 1 true 5)),
  (-91416996645777569436030990503,entryNat% (Set00.value 1 true 4)),
  (-1647382043991963880360568836983,entryNat% (Set00.value 1 true 3)),
  (-55062351713964339024351630653082,entryNat% (Set00.value 1 true 2)),
  (-199422629862804578287760838475311,entryNat% (Set00.value 1 true 1)),
  (-22697759315364449572850608591838,entryNat% (Set00.value 1 true 0))]
noncomputable def input1_0 : List Patch.Pair := [
  (0,entryNat% (Set00.value 0 true 16)),
  (9817500762485317457072585508868774,entryNat% (Set00.value 0 true 15)),
  (1,entryNat% (Set00.value 0 true 14)),
  (1,entryNat% (Set00.value 0 true 13)),
  (1,entryNat% (Set00.value 0 true 12)),
  (20,entryNat% (Set00.value 0 true 11)),
  (40609,entryNat% (Set00.value 0 true 10)),
  (77076490,entryNat% (Set00.value 0 true 9)),
  (131666304955,entryNat% (Set00.value 0 true 8)),
  (199928562951854,entryNat% (Set00.value 0 true 7)),
  (265633652517586799,entryNat% (Set00.value 0 true 6)),
  (302513356233831129869,entryNat% (Set00.value 0 true 5)),
  (287094430721015695988224,entryNat% (Set00.value 0 true 4)),
  (217969118923302346620494239,entryNat% (Set00.value 0 true 3)),
  (124115617686003982664456628980,entryNat% (Set00.value 0 true 2)),
  (47115807443037569061198346130937,entryNat% (Set00.value 0 true 1)),
  (8933934627753511897590922464010,entryNat% (Set00.value 0 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_1,input1_0]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P016
