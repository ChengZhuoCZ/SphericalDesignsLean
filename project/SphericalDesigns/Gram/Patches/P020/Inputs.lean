import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P020
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨171,wideNat% "AAQDAAAAAAAAAgAB",#[
  Patch.decode (wideNat% "gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf///////////8UB8nHdFZ8rHyGfBU66SgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf/////////////////////////////9of///////////////////////////+yq6f//////////////////////////cKneyf////////////////////////xDiMq7tf//////////////////////6dbHuZLi1f////////////////////+M++0iGIzk7f///////////////////gBXp9UKkGKHQf/////////////////4lzVJlL6AjM3rNf///////////////+oGpTQOftPxi66Avf//////////////zx+Tx+YbyI8NHbr3Ff////////////+3hdMzMjXzMFjZpLrsKf/////////////yQdJ9cRQE3yxQvPza4gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf///////////8USodadaUEG0A5MdOAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAf/////////////////////////////9pf///////////////////////////+y1Tf//////////////////////////cPcHIf////////////////////////xFi6eOCf//////////////////////6eK1miBa/f////////////////////+NOdbKGWlrHf///////////////////gFrFE+DqPKRNf/////////////////4mzJTJAXTnvfYcf///////////////+oSeVCZQg35xOdWqf//////////////zznjLivT+N23+tHbif////////////+3rNbbRudfhVwMHx5VigAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f////////////myv2pNFadLuu7GZBNT2f///////////+E2Yo6n6GwcxBifqpeuUf////////////////////ztPQKFqHxZaf///////////////////6NEeM3Cj8kF2f//////////////////+P7Z7+jY9lTF5f//////////////////TCgKv3tQhNsR5f/////////////////0uknScg/ZK26xWf////////////////8SH9q50mxZIKplaf////////////////QbgV8qtWOEiaB1Ef///////////////zxVRiCb9lmH85O/Wf//////////////+KqNtI0JQRzxszFgRf//////////////qgM1qlIvg3kJtspNtf/////////////91ufiQL3RoxeARRwwXf/////////////xDKsOhRYpddgrsoZRrf/////////////OrFmFpV0ARCbzb8Fhvf////////////+aufgMueqwZ/sApKxeEf/////////////3YsNsPwtvOJFcHosJ/f////////////m55Ok76X5/FxVwWr152f///////////+FDJjcnZdw4rI+7igAAAf////////////////////zzUekjR4NYsf///////////////////6Pk0Cqg9DAoUf//////////////////+Q21saaYGzOO0f//////////////////TXYoOEi8MavCef/////////////////01HJP6E0S1dKEef////////////////8UBuUR5XuKTHqNXf////////////////Q6p38QxtNevgv0Of///////////////z4hYOIubU+kS1ygJf//////////////+MFnVI6Oe2ccfL0aCf//////////////qv2PgnclUBYq1TC7jf/////////////938WUrZtulJm6XhMqff/////////////xTHaZb1H1LDZAB4aeXf/////////////QBsTtZl7N11FpvEXhwf////////////+ffoeNf+5h5o3Kwbn39gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f////////////ecnT9ql37mDJkNNG/fdf////////////mSJk1b15AHNbfbuAAAAf/////////////////////BWZ5s450MkgAAAAAAAAAAAAAAAAAAAIDMYux27IV4sf///////////////////7TFz73zIRHv8gAAAAAAAAAAAAAAAAAAq+QrGvAlVnAXCgAAAAAAAAAAAAAAAAAAdFiyfgdQ0RXIcgAAAAAAAAAAAAAAAACUJLRHwVBrcUOCAgAAAAAAAAAAAAAAAAHUiUM5HFtiQy4bQgAAAAAAAAAAAAAAAEcO7b4QTjKuhgN9ngAAAAAAAAAAAAAAAihBLsIs0WuLPqI6HgAAAAAAAAAAAAAADnT3nt7cRqkcaAj6cgAAAAAAAAAAAAABAAPirOL/327NM2C81gAAAAAAAAAAAAABQZqOFGBVSe6ZT2nHTgAAAAAAAAAAAAAgw19cZ0sx4yMxzY1MvgAAAAAAAAAAAABT0xf+tfqBBfauWKo9df//////////////lJxVTP3OeKpNlQvVAf////////////ejLnhDZ+/h41rXQvzvdf////////////mOIziFM8/2tINaEAAAAgAAAAAAAAAAAAAAAAAAAAAYZOscUP3+ngAAAAAAAAAAAAAAAAAAAIc+Egr5jKHCNgAAAAAAAAAAAAAAAAAAAEFYUE3Wx3hoEgAAAAAAAAAAAAAAAAAAtM5rryjQOCh7KgAAAAAAAAAAAAAAAAABFn0HPCLOvOa+BgAAAAAAAAAAAAAAAACcyYoiVcjdDUUYrgAAAAAAAAAAAAAAAAJQ7FlL3C3dX8/sugAAAAAAAAAAAAAAAEx1+T4jmgTTSWYn+gAAAAAAAAAAAAAAAmEZ6S9dKQjJWDjx0gAAAAAAAAAAAAAAEFVQb/EYAoGuFe6FHgAAAAAAAAAAAAABDMSufqbyt9Y8j5VzHgAAAAAAAAAAAAABg8+UttzoeMxs96AMVgAAAAAAAAAAAAAhrBBdWpDqZRf1x/k8hgAAAAAAAAAAAABUTaGB5/jJnXJlCGkCngAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f////////////hS0xxOe12Bf79fDZBEif////////////lYYciU2rBcjqzT2gAAAf///////////////////+u8DZxxU0onnf///////////////////xKM0TaEQlnP2f//////////////////4pOZDEOHWK4AGf/////////////////+lXxxxoWXLr5Mlf/////////////////jKPQOCnpciWd7Wf////////////////5iMynG0svtuznQcf///////////////+9gHktC4V/AigTTkf///////////////rlCi6V5R0nG496V4f///////////////DgHf426kSFsanAMbf//////////////YppMy477TZJnjw/ElgAAAAAAAAAAAAAApxZMbbRLHQIrXbV0Jf/////////////bNQqAeRpr/oqriz+u/gAAAAAAAAAAAABOsDLsBkSJI91s+oq84gAAAAAAAAAAAAA2DdkBA8tDRcjzQqd8yf/////////////p4jvHidXIz1CyLiiZef////////////iZG3hgZsnLEdiQRxAn4f////////////lT+8nTClsAzskMLgAAAf///////////////////+5hnyD5RMjoyf///////////////////0Wtc7rh4HnzBf//////////////////5q5EHzTq51EYLf/////////////////+2xxxmYSg6aaNGf/////////////////nuCPP7I3A40Aycf////////////////6lcXWPNZLEk4GFNf////////////////LEgM+GbKbn/E5nJf///////////////uQnQy1lcoO93O4Z1f///////////////b9OLR3aE4bkNIFohf//////////////csZghyfzIqDCVbVf0gAAAAAAAAAAAAABAYeKw8H3HBGnyuXZof/////////////eJXfY7Q5NsusEE35jNgAAAAAAAAAAAABWbqFSYukBFTlcrB+n6gAAAAAAAAAAAABE9laIkF++QbbRQe/DFgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_10 : List Patch.Pair := [
  (-9608247445947142315581517460141576,entryNat% (Set02.value 2 false 16)),
  (-8660672320557600000000000000000000,entryNat% (Set02.value 2 false 15)),
  (-81251753982205740494,entryNat% (Set02.value 2 false 14)),
  (-859260650728376599359,entryNat% (Set02.value 2 false 13)),
  (-29891721596370737150453,entryNat% (Set02.value 2 false 12)),
  (-345782171231779451985082,entryNat% (Set02.value 2 false 11)),
  (-7338392359742303718339428,entryNat% (Set02.value 2 false 10)),
  (-104740365851334983880253107,entryNat% (Set02.value 2 false 9)),
  (-1023808096445558164393059895,entryNat% (Set02.value 2 false 8)),
  (-21961569361582285850052688267,entryNat% (Set02.value 2 false 7)),
  (-44619585348956201116860655071,entryNat% (Set02.value 2 false 6)),
  (-2797251087486452165435309860876,entryNat% (Set02.value 2 false 5)),
  (5100896499673603764222646908520,entryNat% (Set02.value 2 false 4)),
  (-171658348386879631861834517079859,entryNat% (Set02.value 2 false 3)),
  (438263062619050315818112188410362,entryNat% (Set02.value 2 false 2)),
  (349680190458341410700471217942725,entryNat% (Set02.value 2 false 1)),
  (0,entryNat% (Set02.value 2 false 0))]
noncomputable def input0_9 : List Patch.Pair := [
  (-10855239311563133236507702856827939,entryNat% (Set02.value 1 false 16)),
  (-8365796342036224000000000000000000,entryNat% (Set02.value 1 false 15)),
  (439447065357942695,entryNat% (Set02.value 1 false 14)),
  (623695774849411084429,entryNat% (Set02.value 1 false 13)),
  (301350509162365065732,entryNat% (Set02.value 1 false 12)),
  (213458438915319512309450,entryNat% (Set02.value 1 false 11)),
  (328781061644225814835073,entryNat% (Set02.value 1 false 10)),
  (47386042911931385976538667,entryNat% (Set02.value 1 false 9)),
  (179200052732083686096501550,entryNat% (Set02.value 1 false 8)),
  (5915870520708718047857838590,entryNat% (Set02.value 1 false 7)),
  (47126923827947474763719261300,entryNat% (Set02.value 1 false 6)),
  (323513517189671977689615671623,entryNat% (Set02.value 1 false 5)),
  (5323504391734566273765207268551,entryNat% (Set02.value 1 false 4)),
  (7681385518655088746279828194069,entryNat% (Set02.value 1 false 3)),
  (170737956372725790068791463268129,entryNat% (Set02.value 1 false 2)),
  (427468239838451653604104864415911,entryNat% (Set02.value 1 false 1)),
  (0,entryNat% (Set02.value 1 false 0))]
noncomputable def input0_2 : List Patch.Pair := [
  (-8143924007394606383393479072981386,entryNat% (Set00.value 2 false 16)),
  (-39899813357913696000000000000000000,entryNat% (Set00.value 2 false 15)),
  (-14063481283193809364,entryNat% (Set00.value 2 false 14)),
  (-424764868437101245932,entryNat% (Set00.value 2 false 13)),
  (-8200916319591331994700,entryNat% (Set00.value 2 false 12)),
  (-210780996621658857213794,entryNat% (Set00.value 2 false 11)),
  (-3375964863561478884253410,entryNat% (Set00.value 2 false 10)),
  (-71318483409047421410434217,entryNat% (Set00.value 2 false 9)),
  (-910727860292617446709068530,entryNat% (Set00.value 2 false 8)),
  (-14999934958450431690069825527,entryNat% (Set00.value 2 false 7)),
  (-143492443637671415753737288062,entryNat% (Set00.value 2 false 6)),
  (-1683787194061058461877337837853,entryNat% (Set00.value 2 false 5)),
  (-10779550070620335253571191387489,entryNat% (Set00.value 2 false 4)),
  (-74544524745296778630534545692777,entryNat% (Set00.value 2 false 3)),
  (-243254836484855038603569371449232,entryNat% (Set00.value 2 false 2)),
  (-489342257884602588610837311750659,entryNat% (Set00.value 2 false 1)),
  (0,entryNat% (Set00.value 2 false 0))]
noncomputable def input0_0 : List Patch.Pair := [
  (0,entryNat% (Set00.value 0 false 16)),
  (-76491902281608450000000000000000000,entryNat% (Set00.value 0 false 15)),
  (0,entryNat% (Set00.value 0 false 14)),
  (0,entryNat% (Set00.value 0 false 13)),
  (0,entryNat% (Set00.value 0 false 12)),
  (-151,entryNat% (Set00.value 0 false 11)),
  (-316077,entryNat% (Set00.value 0 false 10)),
  (-599932472,entryNat% (Set00.value 0 false 9)),
  (-1024837688446,entryNat% (Set00.value 0 false 8)),
  (-1556163715393857,entryNat% (Set00.value 0 false 7)),
  (-2067585769297782073,entryNat% (Set00.value 0 false 6)),
  (-2354642585544273648563,entryNat% (Set00.value 0 false 5)),
  (-2234627855987185534765540,entryNat% (Set00.value 0 false 4)),
  (-1696584164547292615074523734,entryNat% (Set00.value 0 false 3)),
  (-966066168360185235813002086686,entryNat% (Set00.value 0 false 2)),
  (-366730540558107119185712178031262,entryNat% (Set00.value 0 false 1)),
  (0,entryNat% (Set00.value 0 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_10,input0_9,input0_2,input0_0]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_10 : List Patch.Pair := [
  (-9964622844507402348666467269734110,entryNat% (Set02.value 2 true 16)),
  (-8638369688975712000000000000000000,entryNat% (Set02.value 2 true 15)),
  (-93457741670882571801,entryNat% (Set02.value 2 true 14)),
  (-1095044534541438520330,entryNat% (Set02.value 2 true 13)),
  (-34737073710854485344250,entryNat% (Set02.value 2 true 12)),
  (-427980859657371295706331,entryNat% (Set02.value 2 true 11)),
  (-8716363023049967742099754,entryNat% (Set02.value 2 true 10)),
  (-125063419496646379450764260,entryNat% (Set02.value 2 true 9)),
  (-1286261307240082948289907484,entryNat% (Set02.value 2 true 8)),
  (-25280287411523086546050243208,entryNat% (Set02.value 2 true 7)),
  (-74893106167836730542793161957,entryNat% (Set02.value 2 true 6)),
  (-3117574036525261378931027349211,entryNat% (Set02.value 2 true 5)),
  (3309501051631069433055639592201,entryNat% (Set02.value 2 true 4)),
  (-186561703139339732521887453942849,entryNat% (Set02.value 2 true 3)),
  (398996966318480943067492109168440,entryNat% (Set02.value 2 true 2)),
  (274086811045962331693375780675378,entryNat% (Set02.value 2 true 1)),
  (-112142838828259820567672453978530,entryNat% (Set02.value 2 true 0))]
noncomputable def input1_9 : List Patch.Pair := [
  (-10888539345177968685071818228500515,entryNat% (Set02.value 1 true 16)),
  (-8345452899014784000000000000000000,entryNat% (Set02.value 1 true 15)),
  (-1128600740237458652,entryNat% (Set02.value 1 true 14)),
  (593977708790449004076,entryNat% (Set02.value 1 true 13)),
  (-346924682351086371844,entryNat% (Set02.value 1 true 12)),
  (202933408069612822332866,entryNat% (Set02.value 1 true 11)),
  (137357671804248697172508,entryNat% (Set02.value 1 true 10)),
  (44773588020195990598377600,entryNat% (Set02.value 1 true 9)),
  (141606371958729292699633360,entryNat% (Set02.value 1 true 8)),
  (5497870841425712769145036647,entryNat% (Set02.value 1 true 7)),
  (42728631602603367947341172359,entryNat% (Set02.value 1 true 6)),
  (286348472815343901332872511132,entryNat% (Set02.value 1 true 5)),
  (5070903023087701039202833018677,entryNat% (Set02.value 1 true 4)),
  (6370018155570521894857951834579,entryNat% (Set02.value 1 true 3)),
  (166129027948008570005298023191343,entryNat% (Set02.value 1 true 2)),
  (425041141368837952499579573931869,entryNat% (Set02.value 1 true 1)),
  (-2127064691932998652135267437248,entryNat% (Set02.value 1 true 0))]
noncomputable def input1_2 : List Patch.Pair := [
  (-8180160905663246660882439748659978,entryNat% (Set00.value 2 true 16)),
  (-39964535996549119631157678843761772,entryNat% (Set00.value 2 true 15)),
  (-14173038440297327014,entryNat% (Set00.value 2 true 14)),
  (-427653319806921064074,entryNat% (Set00.value 2 true 13)),
  (-8269438710447682014855,entryNat% (Set00.value 2 true 12)),
  (-212321830670085267209095,entryNat% (Set00.value 2 true 11)),
  (-3406846973261023642145706,entryNat% (Set00.value 2 true 10)),
  (-71893479231805235928589990,entryNat% (Set00.value 2 true 9)),
  (-920142044983023327266726588,entryNat% (Set00.value 2 true 8)),
  (-15138993015782127598936199210,entryNat% (Set00.value 2 true 7)),
  (-145260384319073924844518352879,entryNat% (Set00.value 2 true 6)),
  (-1703157160952617651846029077651,entryNat% (Set00.value 2 true 5)),
  (-10955159368166370983187807007721,entryNat% (Set00.value 2 true 4)),
  (-75808116653619850393407853587349,entryNat% (Set00.value 2 true 3)),
  (-250116382624053977654751101167505,entryNat% (Set00.value 2 true 2)),
  (-513517950459954725746658575181948,entryNat% (Set00.value 2 true 1)),
  (-43679211516960857785511389773185,entryNat% (Set00.value 2 true 0))]
noncomputable def input1_0 : List Patch.Pair := [
  (0,entryNat% (Set00.value 0 true 16)),
  (-76576505947385476165166166969176430,entryNat% (Set00.value 0 true 15)),
  (0,entryNat% (Set00.value 0 true 14)),
  (0,entryNat% (Set00.value 0 true 13)),
  (0,entryNat% (Set00.value 0 true 12)),
  (-152,entryNat% (Set00.value 0 true 11)),
  (-316742,entryNat% (Set00.value 0 true 10)),
  (-601196622,entryNat% (Set00.value 0 true 9)),
  (-1026997178643,entryNat% (Set00.value 0 true 8)),
  (-1559442791024459,entryNat% (Set00.value 0 true 7)),
  (-2071942489637177029,entryNat% (Set00.value 0 true 6)),
  (-2359604178623882812976,entryNat% (Set00.value 0 true 5)),
  (-2239336559623922428708147,entryNat% (Set00.value 0 true 4)),
  (-1700159127601758303639855057,entryNat% (Set00.value 0 true 3)),
  (-968101817950831064782761706043,entryNat% (Set00.value 0 true 2)),
  (-367503298055693038677347099821302,entryNat% (Set00.value 0 true 1)),
  (-69684690096477392801209195219272,entryNat% (Set00.value 0 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_10,input1_9,input1_2,input1_0]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P020
