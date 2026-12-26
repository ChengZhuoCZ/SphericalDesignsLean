import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P019
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨154,wideNat% "AgAAAAAAAAEA",#[
  Patch.decode (wideNat% "f////////////9Hg/kBqeSDm453he+t9f///////////89cKx2xgCoy+bPE7apDVf////////////////////////+N0WZcQf///////////////////////8qSXRWxcf//////////////////////7fPnvruWhf/////////////////////46ZHPUczQEf////////////////////3stcxlLIe9gf///////////////////1oIJRTQEOuE5f//////////////////1g/1WW5PNlWSwf/////////////////2a6Iz2YeDUoDT6f////////////////3sYJZDNf2VR7XKHf///////////////7LJ635Y+64l0cIfif//////////////8gZ/PPwrmvuDo5tkWf//////////////Aq8b5pww7h/6m6XmJf/////////////fLOeXgLrkjHcRZRdw7f////////////+JhvJghJIzf9qwm4ffzf/////////////yVFKXmr1m12T9rhIs4f////////////9L2qsl1vPCyjL8Yb+dEf///////////89r/FE3WKY9gOWTkQAAAf////////////////////////+OjiueEf///////////////////////8reaVbZQf//////////////////////7hHvFhbhYf/////////////////////48/ZrzIKwKf////////////////////3wJzXqDRO3bf///////////////////1sIBo4dbkIE+f//////////////////1lRBysRZM8V+Mf/////////////////2e69eZTU3fAxIof////////////////3voCIKJzggRBYAQf///////////////7NeYqga8zI/rkRdbf//////////////8hskhcj0OcabfRPAFf//////////////BRTK6ct+VwM1SZc01f/////////////fXczca+4MpmspNgAksf////////////+LdoPLrmPFr5D3eMPo1gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f////////////jZ/y4wHgiF1E+9QkAkBf////////////oT53SHmD9V/7K7mwAAAgAAAAAAAAAAAAAAAAAAAAHBuruxocgpBgAAAAAAAAAAAAAAAAAAAFqm3wZx7ObjtgAAAAAAAAAAAAAAAAAAAzXXk0Dy5PN/9gAAAAAAAAAAAAAAAAAAisKE77e991Yy5gAAAAAAAAAAAAAAAAAEb+c08p1gkJLusgAAAAAAAAAAAAAAAACPuPa7TVSfS5Ug+gAAAAAAAAAAAAAAAARjN0z4DbvfQTF5CgAAAAAAAAAAAAAAAFuZ7FRSZba3r+6EcgAAAAAAAAAAAAAAAsds3YXWMT7DYLOrBgAAAAAAAAAAAAAAH0ToBj4VEoduQDumcgAAAAAAAAAAAAAA6Mffab0DhKcz+lnpogAAAAAAAAAAAAAEwV67v9F1s7eqLKv7lgAAAAAAAAAAAAAYRm8uf3235evFKHl8zgAAAAAAAAAAAABGTUudXsnu2Uzw7iwdxgAAAAAAAAAAAAAAMoULj9z7/WQBFnj6Bf////////////jd20nZ7dov7QntTTp7jf////////////oQcevAvICigr38FQAAAgAAAAAAAAAAAAAAAAAAAAHeelbrgHn+vgAAAAAAAAAAAAAAAAAAAFzh/CNYCaggUgAAAAAAAAAAAAAAAAAAA2nhQLlnHHl6ogAAAAAAAAAAAAAAAAAAjjPa0SwkT/k5LgAAAAAAAAAAAAAAAAAEswXqUFRqXrRT7gAAAAAAAAAAAAAAAACTaqOj1tZAsfcs3gAAAAAAAAAAAAAAAASckDhRm1a+NMHmfgAAAAAAAAAAAAAAAF4eo4ZaRPWDtK/9qgAAAAAAAAAAAAAAAuRkBSkUgQhUPRl8qgAAAAAAAAAAAAAAIDMFC+Icbw5H01yKVgAAAAAAAAAAAAAA79dxBvqQ2PX9U+Lp7gAAAAAAAAAAAAAE4opy2cOTvKGXvqWEogAAAAAAAAAAAAAYyve07/aNWvAWoo5lQgAAAAAAAAAAAABGVzypHwHEb90AbUqkAgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_8 : List Patch.Pair := [
  (-9259647130603783114994628871414045,entryNat% (Set02.value 0 false 16)),
  (-7705059213301296000000000000000000,entryNat% (Set02.value 0 false 15)),
  (8619491366690258863,entryNat% (Set02.value 0 false 14)),
  (428346095998742431764,entryNat% (Set02.value 0 false 13)),
  (4030059688314498080424,entryNat% (Set02.value 0 false 12)),
  (167883147986888420118091,entryNat% (Set02.value 0 false 11)),
  (1420278999175092645991675,entryNat% (Set02.value 0 false 10)),
  (44553921238919433070431031,entryNat% (Set02.value 0 false 9)),
  (356803381704213224047540639,entryNat% (Set02.value 0 false 8)),
  (7282157730474970668117786474,entryNat% (Set02.value 0 false 7)),
  (57284956054845801613693968170,entryNat% (Set02.value 0 false 6)),
  (637772759175872454731457045141,entryNat% (Set02.value 0 false 5)),
  (4750551689898676151494911769211,entryNat% (Set02.value 0 false 4)),
  (24769512730022622779379638952232,entryNat% (Set02.value 0 false 3)),
  (125714645213197140849830347905360,entryNat% (Set02.value 0 false 2)),
  (356670073987459171277895097297152,entryNat% (Set02.value 0 false 1)),
  (0,entryNat% (Set02.value 0 false 0))]
noncomputable def input0_1 : List Patch.Pair := [
  (-913447857787706230789941199116476,entryNat% (Set00.value 1 false 16)),
  (-63058084402116720000000000000000000,entryNat% (Set00.value 1 false 15)),
  (-121810262140,entryNat% (Set00.value 1 false 14)),
  (-14604594465200,entryNat% (Set00.value 1 false 13)),
  (-1261707753834408,entryNat% (Set00.value 1 false 12)),
  (-126947847527420918,entryNat% (Set00.value 1 false 11)),
  (-9508843212144054821,entryNat% (Set00.value 1 false 10)),
  (-760783616575714328258,entryNat% (Set00.value 1 false 9)),
  (-49196281240222084014196,entryNat% (Set00.value 1 false 8)),
  (-2876293034159775395147224,entryNat% (Set00.value 1 false 7)),
  (-159691388004491502089306096,entryNat% (Set00.value 1 false 6)),
  (-5929060209072379606883821733,entryNat% (Set00.value 1 false 5)),
  (-275198506705832232752246362107,entryNat% (Set00.value 1 false 4)),
  (-4969958445950794093805553988299,entryNat% (Set00.value 1 false 3)),
  (-165471974097827555172806792574676,entryNat% (Set00.value 1 false 2)),
  (-590913052919700507336477584065995,entryNat% (Set00.value 1 false 1)),
  (0,entryNat% (Set00.value 1 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_8,input0_1]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_8 : List Patch.Pair := [
  (-9279218627091087951231661563180799,entryNat% (Set02.value 0 true 16)),
  (-7687519399753424000000000000000000,entryNat% (Set02.value 0 true 15)),
  (8101605110073920065,entryNat% (Set02.value 0 true 14)),
  (418057825812584446189,entryNat% (Set02.value 0 true 13)),
  (3790077678866810068989,entryNat% (Set02.value 0 true 12)),
  (163818705515817414790329,entryNat% (Set02.value 0 true 11)),
  (1341037742805736657042348,entryNat% (Set02.value 0 true 10)),
  (43437464758329705173960766,entryNat% (Set02.value 0 true 9)),
  (339471211352621264814235202,entryNat% (Set02.value 0 true 8)),
  (7087304394524312882340667676,entryNat% (Set02.value 0 true 7)),
  (55043863020834646553996880577,entryNat% (Set02.value 0 true 6)),
  (619349629719902994690378492316,entryNat% (Set02.value 0 true 5)),
  (4610697827514179223812241259112,entryNat% (Set02.value 0 true 4)),
  (24112498086436755571857777426149,entryNat% (Set02.value 0 true 3)),
  (123089552728094025743055464587059,entryNat% (Set02.value 0 true 2)),
  (356473160598483254967139044099953,entryNat% (Set02.value 0 true 1)),
  (1000645902394580015135586139777,entryNat% (Set02.value 0 true 0))]
noncomputable def input1_1 : List Patch.Pair := [
  (-935447455901880947271221352076419,entryNat% (Set00.value 1 true 16)),
  (-63138287096008022628863813453442859,entryNat% (Set00.value 1 true 15)),
  (-122602023152,entryNat% (Set00.value 1 true 14)),
  (-14686250242980,entryNat% (Set00.value 1 true 13)),
  (-1269961973635679,entryNat% (Set00.value 1 true 12)),
  (-127679190778301436,entryNat% (Set00.value 1 true 11)),
  (-9570867080620544160,entryNat% (Set00.value 1 true 10)),
  (-765393154506368556743,entryNat% (Set00.value 1 true 9)),
  (-49511252959080185764688,entryNat% (Set00.value 1 true 8)),
  (-2895243218443233696664326,entryNat% (Set00.value 1 true 7)),
  (-160673104249490096667135353,entryNat% (Set00.value 1 true 6)),
  (-5973931147374309317610010654,entryNat% (Set00.value 1 true 5)),
  (-276795885891992754751427651306,entryNat% (Set00.value 1 true 4)),
  (-5017439917970441960127257282167,entryNat% (Set00.value 1 true 3)),
  (-166440450894224881935596002091973,entryNat% (Set00.value 1 true 2)),
  (-600728789250583149850632761772045,entryNat% (Set00.value 1 true 1)),
  (-69318251937645696494538493490376,entryNat% (Set00.value 1 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_8,input1_1]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P019
