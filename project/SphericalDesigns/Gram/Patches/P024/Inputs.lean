import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P024
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨220,wideNat% "AAQAAAAAAAAAAAAAAAMAAAIB",#[
  Patch.decode (wideNat% "gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf///////////zhVW/eJ0wcIGpkt6pRPHgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf/////////////////////////////3/f///////////////////////////76RNf/////////////////////////+Gtx75f////////////////////////Nau0u2Yf//////////////////////tP5VOQTYXf////////////////////56tyKayT9Vlf//////////////////+Tw8X26Z6K/xLf/////////////////m7BbRqKwpPwe5pf///////////////7WgVojOmZJFOzruwf//////////////WpJC81mZHPfdn7Ph0f////////////8KsUD8DGfUo6Lgo7O81f/////////////RfFJGHEPBuEc4pwkMMgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf///////////ziN1P3GAchl0+GgUIAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf/////////////////////////////3/f///////////////////////////760bf/////////////////////////+G+Gh+f////////////////////////NhiehW6f//////////////////////tSa1bB692f////////////////////57iK+YVgJW3f//////////////////+T/gk4NHduY6Mf/////////////////m+ZajPtik3vgXof///////////////7XIX4bzBvQ5riKvMf//////////////WutPr/bNcbNbAii/nf////////////8LNU1cUnGSEiPaQfCD+gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "gAAAAAAAAAAAAGTKL0+lpzuO2DhGpBkNgAAAAAAAAAAAGpLVqhgbVqjYcc0+5bKxgAAAAAAAAAAAAAAAAAAAAAAAAD5hnRTEgAAAAAAAAAAAAAAAAAAAAAAAHTCH9KR+gAAAAAAAAAAAAAAAAAAAAAAJ3BsWzuOjgAAAAAAAAAAAAAAAAAAAAAPfSA+5HfEqgAAAAAAAAAAAAAAAAAAAASJCu1QXnCRVgAAAAAAAAAAAAAAAAAAAWqx6EsaqpeBrgAAAAAAAAAAAAAAAAAAW6XGOZlQ6x11KgAAAAAAAAAAAAAAAAAU7zm0QE17NfVLngAAAAAAAAAAAAAAAASJxSRaV5qIWmTkcgAAAAAAAAAAAAAAAKi7Xzj8TqEVItRRUgAAAAAAAAAAAAAAHooEoUajrFLyHeyqHgAAAAAAAAAAAAACKZQb/C4hbT2TMkhcFgAAAAAAAAAAAABHu4Vm1OQeVm13JQ7/WgAAAAAAAAAAAAEC5u9QqOoEFw1Vh4r2SgAAAAAAAAAAAAAd3/GQH4K2fFHB25EdbgAAAAAAAAAAAAGJrYEXEYxqFq84Vt3BcgAAAAAAAAAAAGooxdL2vcceqQlPzgAAAgAAAAAAAAAAAAAAAAAAAAAAAAD36e3HNgAAAAAAAAAAAAAAAAAAAAAAAHQb70wXZgAAAAAAAAAAAAAAAAAAAAAAJy7M/i7dFgAAAAAAAAAAAAAAAAAAAAAPZmnv2kg13gAAAAAAAAAAAAAAAAAAAASBhMCK5mM+tgAAAAAAAAAAAAAAAAAAAWiCuVXJkYV4mgAAAAAAAAAAAAAAAAAAWxCE+sGd7cAatgAAAAAAAAAAAAAAAAAUzCXT0Mn5Z4ZEngAAAAAAAAAAAAAAAASCq/DqzOM+7LFHngAAAAAAAAAAAAAAAKd27RkJTmO8ALLBLgAAAAAAAAAAAAAAHlzmjJAD/E36SpaRmgAAAAAAAAAAAAACJFcCWA/m9rq4BzYPCgAAAAAAAAAAAABHUKsPeu7jXfUzSMFqogAAAAAAAAAAAAD+q/S9dBMvX7ZZzZYY7gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f////////////AH41fMUt0Rs5f19yEhCf///////////8kdQUVx+cEJQ8P4BlT3tf///////////////////5VF30qw6YYJUf//////////////////9hUmzJhyBqkekf//////////////////Vm2U/3XaOm1Vxf/////////////////yl9Gm1tKCMArHmf////////////////9BhX+mJ5oFgNWfRf////////////////OgfZC26uFysOWuNf///////////////3OMFKRA0d9Q8TW2sf//////////////+OTAhSBVUnDtdytqYf//////////////w2Nd+XR3S2kKSbaKYf/////////////90cpki5CGiqSowW4WCf/////////////zffC4zsL2zZZw7ZUcRf////////////+8coyHLmhf5dNKXwdnyf////////////84IYS/1FmrvYXdgCmjkf////////////7NDeGdINOqSflTV7IOEf/////////////vmTqQyQdzFTD9zL+F8f////////////AZnBw2J7WsXczaSn5Ihf///////////8k4YdmjYoJ21+2MAYAAAf///////////////////5YCnk+NMI7Cbf//////////////////9iVCAJRNapzjrf//////////////////V6k0feB1ATF7Yf/////////////////yrsVEaHhef+931f////////////////9DAOLZNkpqjeg5cf////////////////O3S7HpkATv8agYIf///////////////3S/aWdJiBOCMNplIf//////////////+PNdG7J8jruuQ0Dnkf//////////////w/vg6XXnCxQv+JjuOf/////////////91yPtfKBbkbbupIkoOf/////////////zpZ5P4icJEDjNpGhDkf////////////+9WlcO9DRDcN3Rnbx03f////////////88IfQ4vqf074T0T0XSzf////////////7YTJB0uvNv8Uzm0k9yjgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f////////////HAqFot7k22Ruq6UbUeyf////////////TNNB6thLOE/rBl8wAAAgAAAAAAAAAAAAAAAAAAAACSYI8KF9ME1gAAAAAAAAAAAAAAAAAAAIs731MV8ciA5gAAAAAAAAAAAAAAAAAAApZYjGLWr0sgYgAAAAAAAAAAAAAAAAAAn+UfCtH0cQQaJgAAAAAAAAAAAAAAAAAGbFRBeg0VBn7O/gAAAAAAAAAAAAAAAABikjjXpmgeve/M6gAAAAAAAAAAAAAAAAljQSzunnmqRxaY6gAAAAAAAAAAAAAAAAfP0T2fq8HwIeohEgAAAAAAAAAAAAAAB5z8NP8J83DZL0vUef//////////////6vZbuTX69sJnYfH60gAAAAAAAAAAAAAC4ZB8jVSQPIe/NsyMpf/////////////6vFA3bNrfYWDIs0sUfgAAAAAAAAAAAABTlh9u8krvqD3/W7KKFgAAAAAAAAAAAABq3SJpjl3ksPv+HNMt/f//////////////JecmrKsb3ufXKP5Fkf////////////HSnUdpU8y+CQln7kNNTf////////////TGa8AHdu5aU3hGfAAAAgAAAAAAAAAAAAAAAAAAAAEVBsRy9XjYmgAAAAAAAAAAAAAAAAAAAJVLWBEUdIzzYgAAAAAAAAAAAAAAAAAAA211dmhiiR7CEgAAAAAAAAAAAAAAAAAArn2aq/LTAlZ+EgAAAAAAAAAAAAAAAAAHaKg1w9ht3R/kmgAAAAAAAAAAAAAAAABxelouhkO/rr3M6gAAAAAAAAAAAAAAAAonneVRX/YQqiufDgAAAAAAAAAAAAAAABGpYYn1OoOdk80e/gAAAAAAAAAAAAAAB/fV0ISV4eBvOQVdrf//////////////7pVBPXPnVpA59UWsygAAAAAAAAAAAAAC9jEI4Fp1Tn4EIcScdf/////////////7QrjBV5VEw/8XUNWqEgAAAAAAAAAAAABVFTRzjoHogdoFEn7p9gAAAAAAAAAAAABrqhEmg5/U/tZy4iyqsgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_16 : List Patch.Pair := [
  (-18403171484743045628883672920698029,entryNat% (Set04.value 0 false 16)),
  (-14570777089339968000000000000000000,entryNat% (Set04.value 0 false 15)),
  (4990464599097488934,entryNat% (Set04.value 0 false 14)),
  (688498493778267684056,entryNat% (Set04.value 0 false 13)),
  (4046564654991345692804,entryNat% (Set04.value 0 false 12)),
  (206002189074305727700868,entryNat% (Set04.value 0 false 11)),
  (2239177444675825342871846,entryNat% (Set04.value 0 false 10)),
  (34296602471692822622729018,entryNat% (Set04.value 0 false 9)),
  (785685961721075107535448003,entryNat% (Set04.value 0 false 8)),
  (1366503561225273938348820415,entryNat% (Set04.value 0 false 7)),
  (157824605230824831477405013867,entryNat% (Set04.value 0 false 6)),
  (-344978697103175504343281341646,entryNat% (Set04.value 0 false 5)),
  (15017530670544730670712111572765,entryNat% (Set04.value 0 false 4)),
  (-24031452578556797190338444432764,entryNat% (Set04.value 0 false 3)),
  (431421210160785981803927957387901,entryNat% (Set04.value 0 false 2)),
  (545922980756020042619836923849388,entryNat% (Set04.value 0 false 1)),
  (0,entryNat% (Set04.value 0 false 0))]
noncomputable def input0_4 : List Patch.Pair := [
  (-20639330293015983057138731131629023,entryNat% (Set01.value 0 false 16)),
  (-71108189948519976000000000000000000,entryNat% (Set01.value 0 false 15)),
  (-488791549027748171621,entryNat% (Set01.value 0 false 14)),
  (-11634094833425618355989,entryNat% (Set01.value 0 false 13)),
  (-198739663357614482497832,entryNat% (Set01.value 0 false 12)),
  (-4024907692170207492841995,entryNat% (Set01.value 0 false 11)),
  (-57120698822806219795067300,entryNat% (Set01.value 0 false 10)),
  (-950428560824533812096924152,entryNat% (Set01.value 0 false 9)),
  (-10774124697412017033195382456,entryNat% (Set01.value 0 false 8)),
  (-139626970457478222117434541596,entryNat% (Set01.value 0 false 7)),
  (-1188741318508766329031500612722,entryNat% (Set01.value 0 false 6)),
  (-10950513697773415440253835916786,entryNat% (Set01.value 0 false 5)),
  (-62637420706987919124999965110044,entryNat% (Set01.value 0 false 4)),
  (-337940991386085171063835688231625,entryNat% (Set01.value 0 false 3)),
  (-993165542502541621464970015181645,entryNat% (Set01.value 0 false 2)),
  (-1499381798842537553976942280844125,entryNat% (Set01.value 0 false 1)),
  (0,entryNat% (Set01.value 0 false 0))]
noncomputable def input0_1 : List Patch.Pair := [
  (1996183349451126357633616674517084,entryNat% (Set00.value 1 false 16)),
  (137802609156749280000000000000000000,entryNat% (Set00.value 1 false 15)),
  (266195399117,entryNat% (Set00.value 1 false 14)),
  (31915831920089,entryNat% (Set00.value 1 false 13)),
  (2757245516101445,entryNat% (Set00.value 1 false 12)),
  (277422709268417911,entryNat% (Set00.value 1 false 11)),
  (20779943081365000109,entryNat% (Set00.value 1 false 10)),
  (1662561880238819728934,entryNat% (Set00.value 1 false 9)),
  (107510020007589573559981,entryNat% (Set00.value 1 false 8)),
  (6285644236812482137657639,entryNat% (Set00.value 1 false 7)),
  (348978091160394556689371623,entryNat% (Set00.value 1 false 6)),
  (12956942387393694430487425099,entryNat% (Set00.value 1 false 5)),
  (601399053264482794354329887846,entryNat% (Set00.value 1 false 4)),
  (10860990271846136899976616051650,entryNat% (Set00.value 1 false 3)),
  (361610568877877977713546890336936,entryNat% (Set00.value 1 false 2)),
  (1291338949623747054642649855526459,entryNat% (Set00.value 1 false 1)),
  (0,entryNat% (Set00.value 1 false 0))]
noncomputable def input0_0 : List Patch.Pair := [
  (0,entryNat% (Set00.value 0 false 16)),
  (-258895669260828600000000000000000000,entryNat% (Set00.value 0 false 15)),
  (0,entryNat% (Set00.value 0 false 14)),
  (0,entryNat% (Set00.value 0 false 13)),
  (0,entryNat% (Set00.value 0 false 12)),
  (-513,entryNat% (Set00.value 0 false 11)),
  (-1069797,entryNat% (Set00.value 0 false 10)),
  (-2030540674,entryNat% (Set00.value 0 false 9)),
  (-3468681407046,entryNat% (Set00.value 0 false 8)),
  (-5267015652102282,entryNat% (Set00.value 0 false 7)),
  (-6997982603777108553,entryNat% (Set00.value 0 false 6)),
  (-7969559520303695425908,entryNat% (Set00.value 0 false 5)),
  (-7563355820264320271514136,entryNat% (Set00.value 0 false 4)),
  (-5742284864621605774098388020,entryNat% (Set00.value 0 false 3)),
  (-3269762415988319259674776293401,entryNat% (Set00.value 0 false 2)),
  (-1241241829581285634167025833336578,entryNat% (Set00.value 0 false 1)),
  (0,entryNat% (Set00.value 0 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_16,input0_4,input0_1,input0_0]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_16 : List Patch.Pair := [
  (-18494222998410248684367314697762894,entryNat% (Set04.value 0 true 16)),
  (-14536384743724368000000000000000000,entryNat% (Set04.value 0 true 15)),
  (2636896900203462965,entryNat% (Set04.value 0 true 14)),
  (642102921141846941753,entryNat% (Set04.value 0 true 13)),
  (3054531290060500944920,entryNat% (Set04.value 0 true 12)),
  (188770703000041454372489,entryNat% (Set04.value 0 true 11)),
  (1941281185609457978028991,entryNat% (Set04.value 0 true 10)),
  (29791311096405700147671866,entryNat% (Set04.value 0 true 9)),
  (726339131801598469142324794,entryNat% (Set04.value 0 true 8)),
  (604407706190363720630831172,entryNat% (Set04.value 0 true 7)),
  (150795424676554242322292995358,entryNat% (Set04.value 0 true 6)),
  (-416693844003654746750692065612,entryNat% (Set04.value 0 true 5)),
  (14608968047160579157115723260713,entryNat% (Set04.value 0 true 4)),
  (-26693684315867368513761492941537,entryNat% (Set04.value 0 true 3)),
  (423833487410391983042459975066245,entryNat% (Set04.value 0 true 2)),
  (541863873000645633882357954300799,entryNat% (Set04.value 0 true 1)),
  (-4319857449692644319655901556380,entryNat% (Set04.value 0 true 0))]
noncomputable def input1_4 : List Patch.Pair := [
  (-20729190226058227160728860618110910,entryNat% (Set01.value 0 true 16)),
  (-71245741504523117128060750325793299,entryNat% (Set01.value 0 true 15)),
  (-492191697713701485996,entryNat% (Set01.value 0 true 14)),
  (-11708371856516088969308,entryNat% (Set01.value 0 true 13)),
  (-200195217638547131771535,entryNat% (Set01.value 0 true 12)),
  (-4052004186038093704154650,entryNat% (Set01.value 0 true 11)),
  (-57568600523741916406913071,entryNat% (Set01.value 0 true 10)),
  (-957321007804261190869619827,entryNat% (Set01.value 0 true 9)),
  (-10867009823199290324291850836,entryNat% (Set01.value 0 true 8)),
  (-140757493861573970912378955112,entryNat% (Set01.value 0 true 7)),
  (-1200541322319728660997634940264,entryNat% (Set01.value 0 true 6)),
  (-11056476330458231135075939154558,entryNat% (Set01.value 0 true 5)),
  (-63423326178019198386624322517231,entryNat% (Set01.value 0 true 4)),
  (-342532087799043147075249975993870,entryNat% (Set01.value 0 true 3)),
  (-1013456576859609891980039215748892,entryNat% (Set01.value 0 true 2)),
  (-1556399989531198410140417277525116,entryNat% (Set01.value 0 true 1)),
  (-83165232308043802045308426264196,entryNat% (Set01.value 0 true 0))]
noncomputable def input1_1 : List Patch.Pair := [
  (2044259691275925158901587974035725,entryNat% (Set00.value 1 true 16)),
  (137977878364249192308636750635709105,entryNat% (Set00.value 1 true 15)),
  (267925656772,entryNat% (Set00.value 1 true 14)),
  (32094276592766,entryNat% (Set00.value 1 true 13)),
  (2775283695281059,entryNat% (Set00.value 1 true 12)),
  (279020934287716650,entryNat% (Set00.value 1 true 11)),
  (20915485589309760597,entryNat% (Set00.value 1 true 10)),
  (1672635233400017772651,entryNat% (Set00.value 1 true 9)),
  (108198336582391448427850,entryNat% (Set00.value 1 true 8)),
  (6327056608644286765683431,entryNat% (Set00.value 1 true 7)),
  (351123463340584535573739804,entryNat% (Set00.value 1 true 6)),
  (13055000113567023450838864980,entryNat% (Set00.value 1 true 5)),
  (604889851022655981425899809415,entryNat% (Set00.value 1 true 4)),
  (10964752870931544978502037149445,entryNat% (Set00.value 1 true 3)),
  (363727008517881402222190491058134,entryNat% (Set00.value 1 true 2)),
  (1312789554887374759905243795996050,entryNat% (Set00.value 1 true 1)),
  (151483129717017236354860182685531,entryNat% (Set00.value 1 true 0))]
noncomputable def input1_0 : List Patch.Pair := [
  (0,entryNat% (Set00.value 0 true 16)),
  (-259182020129612380866716257434135609,entryNat% (Set00.value 0 true 15)),
  (0,entryNat% (Set00.value 0 true 14)),
  (0,entryNat% (Set00.value 0 true 13)),
  (0,entryNat% (Set00.value 0 true 12)),
  (-513,entryNat% (Set00.value 0 true 11)),
  (-1072051,entryNat% (Set00.value 0 true 10)),
  (-2034819335,entryNat% (Set00.value 0 true 9)),
  (-3475990450792,entryNat% (Set00.value 0 true 8)),
  (-5278114061928937,entryNat% (Set00.value 0 true 7)),
  (-7012728426464291483,entryNat% (Set00.value 0 true 6)),
  (-7986352604573141828533,entryNat% (Set00.value 0 true 5)),
  (-7579292971034814374089111,entryNat% (Set00.value 0 true 4)),
  (-5754384739575181950781047888,entryNat% (Set00.value 0 true 3)),
  (-3276652306910505142341655005068,entryNat% (Set00.value 0 true 2)),
  (-1243857316496191823215636337856715,entryNat% (Set00.value 0 true 1)),
  (-235855874172692714096400353049844,entryNat% (Set00.value 0 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_16,input1_4,input1_1,input1_0]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P024
