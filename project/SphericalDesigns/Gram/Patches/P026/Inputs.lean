import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P026
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨236,wideNat% "AAADAgAAAAAAAAAAAAAAAAAAAAEA",#[
  Patch.decode (wideNat% "f////////////3Wi+sE/a2K0qtmkc8J5f///////////24UgVkUgH6Y7RtOyP7J/f////////////////////////6pdDMUxf///////////////////////1+3F0EUWf//////////////////////ydu3PDLDkf/////////////////////qvLVt9WZwPf////////////////////nGIWUvhZc4gf///////////////////g4Ybz5wMsKOrf//////////////////gi/gDErtowC4Rf/////////////////jQuabjJaJ94J7uf////////////////nFIcLJofi/1yFeYf///////////////xhdwnsK8wpxdUZeof//////////////1hN9tvSC0PKK6tItFf/////////////9CA1Ts9SSyl/v0vGycf////////////+dhrbGgjCtpWU0L0ZSyf////////////6clNchjbaaf5AR0pefcf/////////////W/PfG0Dg0hi75CjaGpf////////////3jkAFxhNtIXpj1JT7XPf///////////25D9POmCfK4grC6swAAAf////////////////////////6rqoLaMf///////////////////////2CbPASLxf//////////////////////yjXNQkSkLf/////////////////////q2+NDZYgQhf////////////////////nQdaG+JzsmUf///////////////////hEYE6pYSsYO7f//////////////////gvzFYE0Lm1B6kf/////////////////jcw4bL5+mdCTZ5f////////////////nO4GYedahgzEIAxf///////////////xobJ/hQ2Za/Cs0YTf//////////////1lFtkVrcrVPSdztARf/////////////9Dz5gvWJ7BQmf3MWeff////////////+eGWaVQ8ol80F7ogBuGf////////////6iY4tjCytRDrLmaku6hgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f////////////CT4JEwhKCuxpKmBJMhlf////////////QpzqiXIuj2T8DJrAAAAgAAAAAAAAAAAAAAAAAAAABsb73nyhbxPgAAAAAAAAAAAAAAAAAAALkjr/V+NV+BigAAAAAAAAAAAAAAAAAAAidQG0hF49u/lgAAAAAAAAAAAAAAAAAA35c2bsZjhop6cgAAAAAAAAAAAAAAAAAFu1AxskXesHmn9gAAAAAAAAAAAAAAAACfpWQJMQqpQt+wogAAAAAAAAAAAAAAAAi7wbTf/cZ6uO/55gAAAAAAAAAAAAAAAC1b0XRsMyAmrPceJgAAAAAAAAAAAAAAB0CIwl14R+5XjQ319f//////////////+DKgzeqCtDNyh2OCtgAAAAAAAAAAAAACxfj506CEBBVm+Zlvzf/////////////821RoOlwhhR4bPzYMLgAAAAAAAAAAAABQb4ua+yvoyCH+ipRqqgAAAAAAAAAAAAB628RnNkkHCcd9jjnvOf//////////////M6kndtIehP4DZc0f1f////////////CnyGde2k+la5BswnX5Rf////////////QikZKHuCRl2WepXAAAAgAAAAAAAAAAAAAAAAAAAAEQvOT242+YAgAAAAAAAAAAAAAAAAAAAMV+6oVYyLJrAgAAAAAAAAAAAAAAAAAAAzIAezX5vcUhHgAAAAAAAAAAAAAAAAAA8SJZGYhS8U8x8gAAAAAAAAAAAAAAAAAG7726Q8JkfbSUEgAAAAAAAAAAAAAAAACxKNZeIRapJG9sDgAAAAAAAAAAAAAAAAmoWFk3xsxFcPER0gAAAAAAAAAAAAAAADinJtlaYK083EZTygAAAAAAAAAAAAAAB6xTgYDxCkhcSXyyyf///////////////D3G/syKhoO5k7M85gAAAAAAAAAAAAAC3gJfj3AUUgzE7Qwplf/////////////9bQ1tYh2osNNRTLvIMgAAAAAAAAAAAABSIo5SB3bUIKzY7xJdPgAAAAAAAAAAAAB7q2tdUUp5ELiHEKHsZgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f////////////A9AKmsQc2En34vd7xCcf////////////PDCvLY12avSd715AAAAf////////////////////oajn6Ie3yregAAAAAAAAAAAAAAAAAAAH7f+FI5LrsZ2f//////////////////+BCHGCOaQJJ1qgAAAAAAAAAAAAAAAAAAhc+YcpTeV9/6of/////////////////6ikIxfAFT0VK1XgAAAAAAAAAAAAAAAAA4AZIWkir0aaEKwgAAAAAAAAAAAAAAAADx4lhJzVHmIVE0xf///////////////9oJnty5rYz6AMelAgAAAAAAAAAAAAAABHq0Hmg/Rm5dHAexVf//////////////0GZcW97vImU+Kd977gAAAAAAAAAAAAAChkJdC4FKmAccJ+9Buf/////////////1P+CtoADf4hdMSjVDegAAAAAAAAAAAABZvtyiaZQ3wEo11Ogn7gAAAAAAAAAAAACIdn2B/Tt4APyB3GV9uf/////////////+FxOYOF3XYL7r8xgsSf////////////BWmWuoO9m0uBMb3euvXf////////////O7XyPFP0iN5FezaAAAAf////////////////////sEFYiEIS3vKgAAAAAAAAAAAAAAAAAAAJAoIRzGAljSwf//////////////////+YQpph0dCjIBfgAAAAAAAAAAAAAAAAAAncmCd+kojiKwIf/////////////////8MDD4M2Au+zZ5kgAAAAAAAAAAAAAAAABPe8qcfVqLXclEogAAAAAAAAAAAAAAAAIwSDMP9iUJ0ENh7f///////////////+kFkeBHabjd/B8A3gAAAAAAAAAAAAAABQn7Md9xXy4hBubydf//////////////1c47OVWfwQQWPbH17gAAAAAAAAAAAAACphp+td/A9+tJf5Abdf/////////////2CtPLz7FIxHFr/izVrgAAAAAAAAAAAABcDYwuY+Fm+bN866Fj5gAAAAAAAAAAAACKDQ8PcfdqjY63Azh61gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_18 : List Patch.Pair := [
  (-20330076820875072947265993384989737,entryNat% (Set04.value 2 false 16)),
  (-15924877704799616000000000000000000,entryNat% (Set04.value 2 false 15)),
  (-22984857229202850870,entryNat% (Set04.value 2 false 14)),
  (664805692671673119920,entryNat% (Set04.value 2 false 13)),
  (-7654648511036401090465,entryNat% (Set04.value 2 false 12)),
  (186282183652114367556616,entryNat% (Set04.value 2 false 11)),
  (-1152031589705233888076188,entryNat% (Set04.value 2 false 10)),
  (24022432086380039279628584,entryNat% (Set04.value 2 false 9)),
  (169334852826263547599181947,entryNat% (Set04.value 2 false 8)),
  (-1777855429109081878124052425,entryNat% (Set04.value 2 false 7)),
  (99807463389546988381849369757,entryNat% (Set04.value 2 false 6)),
  (-835746369678109478198145417861,entryNat% (Set04.value 2 false 5)),
  (13431223494613927368101026072285,entryNat% (Set04.value 2 false 4)),
  (-50491566670390049047168930859669,entryNat% (Set04.value 2 false 3)),
  (466763758408068506338579100227833,entryNat% (Set04.value 2 false 2)),
  (700001788090960501397309457571509,entryNat% (Set04.value 2 false 1)),
  (0,entryNat% (Set04.value 2 false 0))]
noncomputable def input0_17 : List Patch.Pair := [
  (-19918427427154644120006444791792047,entryNat% (Set04.value 1 false 16)),
  (-15401606735860800000000000000000000,entryNat% (Set04.value 1 false 15)),
  (4913208655741707776,entryNat% (Set04.value 1 false 14)),
  (910788462782620408512,entryNat% (Set04.value 1 false 13)),
  (3772367833265823893575,entryNat% (Set04.value 1 false 12)),
  (284680982995681057950844,entryNat% (Set04.value 1 false 11)),
  (2096425090877150678820100,entryNat% (Set04.value 1 false 10)),
  (53543179779265838272207619,entryNat% (Set04.value 1 false 9)),
  (747220460029300681224242292,entryNat% (Set04.value 1 false 8)),
  (4383308655313293875084367090,entryNat% (Set04.value 1 false 7)),
  (151982377923994508822535154866,entryNat% (Set04.value 1 false 6)),
  (-74448373472866838555389014215,entryNat% (Set04.value 1 false 5)),
  (14538551445202109126763455122021,entryNat% (Set04.value 1 false 4)),
  (-13051800888879789161642196012532,entryNat% (Set04.value 1 false 3)),
  (416473847765870592057293651875663,entryNat% (Set04.value 1 false 2)),
  (627079406187283059951534736964377,entryNat% (Set04.value 1 false 1)),
  (0,entryNat% (Set04.value 1 false 0))]
noncomputable def input0_1 : List Patch.Pair := [
  (-2740343573363118692369823597349425,entryNat% (Set00.value 1 false 16)),
  (-189174253206350160000000000000000000,entryNat% (Set00.value 1 false 15)),
  (-365430786420,entryNat% (Set00.value 1 false 14)),
  (-43813783395599,entryNat% (Set00.value 1 false 13)),
  (-3785123261503221,entryNat% (Set00.value 1 false 12)),
  (-380843542582262751,entryNat% (Set00.value 1 false 11)),
  (-28526529636432164460,entryNat% (Set00.value 1 false 10)),
  (-2282350849727142984773,entryNat% (Set00.value 1 false 9)),
  (-147588843720666252042588,entryNat% (Set00.value 1 false 8)),
  (-8628879102479326185441671,entryNat% (Set00.value 1 false 7)),
  (-479074164013474506267918287,entryNat% (Set00.value 1 false 6)),
  (-17787180627217138820651465197,entryNat% (Set00.value 1 false 5)),
  (-825595520117496698256739086319,entryNat% (Set00.value 1 false 4)),
  (-14909875337852382281416661964897,entryNat% (Set00.value 1 false 3)),
  (-496415922293482665518420377724026,entryNat% (Set00.value 1 false 2)),
  (-1772739158759101522009432752197983,entryNat% (Set00.value 1 false 1)),
  (0,entryNat% (Set00.value 1 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_18,input0_17,input0_1]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_18 : List Patch.Pair := [
  (-20459867559880461104794253090942820,entryNat% (Set04.value 2 true 16)),
  (-15885980462274496000000000000000000,entryNat% (Set04.value 2 true 15)),
  (-27191714606481462562,entryNat% (Set04.value 2 true 14)),
  (585107123239409075830,entryNat% (Set04.value 2 true 13)),
  (-9368512347009458070166,entryNat% (Set04.value 2 true 12)),
  (157976050812761119653544,entryNat% (Set04.value 2 true 11)),
  (-1650161823054108675494569,entryNat% (Set04.value 2 true 10)),
  (16926815778986627422503600,entryNat% (Set04.value 2 true 9)),
  (73105001495932360300186929,entryNat% (Set04.value 2 true 8)),
  (-2937199958816771563888449216,entryNat% (Set04.value 2 true 7)),
  (88721892874201851196034116693,entryNat% (Set04.value 2 true 6)),
  (-942818168664936972413234061573,entryNat% (Set04.value 2 true 5)),
  (12800482869823807842881470451822,entryNat% (Set04.value 2 true 4)),
  (-54511399214952044256802515365666,entryNat% (Set04.value 2 true 3)),
  (455064022162358745368952227629563,entryNat% (Set04.value 2 true 2)),
  (691948868011706123292226707087214,entryNat% (Set04.value 2 true 1)),
  (-9684126807845121062377755374830,entryNat% (Set04.value 2 true 0))]
noncomputable def input1_17 : List Patch.Pair := [
  (-20019360870609017851826084895209371,entryNat% (Set04.value 1 true 16)),
  (-15364902582748992000000000000000000,entryNat% (Set04.value 1 true 15)),
  (1953418170434174031,entryNat% (Set04.value 1 true 14)),
  (853804799367732256866,entryNat% (Set04.value 1 true 13)),
  (2542482067856595283941,entryNat% (Set04.value 1 true 12)),
  (263969276581379318128284,entryNat% (Set04.value 1 true 11)),
  (1732297737724285687851517,entryNat% (Set04.value 1 true 10)),
  (48250060281282310870395944,entryNat% (Set04.value 1 true 9)),
  (675715990031024546167651961,entryNat% (Set04.value 1 true 8)),
  (3509456703439825596015560585,entryNat% (Set04.value 1 true 7)),
  (143642377500799017688701828477,entryNat% (Set04.value 1 true 6)),
  (-154539162270205948957781598035,entryNat% (Set04.value 1 true 5)),
  (14062455381739628165666127109107,entryNat% (Set04.value 1 true 4)),
  (-15938137019818946756124400057589,entryNat% (Set04.value 1 true 3)),
  (407857575027070583473937215462058,entryNat% (Set04.value 1 true 2)),
  (622966430768441748785735649885134,entryNat% (Set04.value 1 true 1)),
  (-4047355659885539130904614320139,entryNat% (Set04.value 1 true 0))]
noncomputable def input1_1 : List Patch.Pair := [
  (-2806342367705642841813664056229255,entryNat% (Set00.value 1 true 16)),
  (-189414861288024067886591440360328577,entryNat% (Set00.value 1 true 15)),
  (-367806069455,entryNat% (Set00.value 1 true 14)),
  (-44058750728938,entryNat% (Set00.value 1 true 13)),
  (-3809885920907036,entryNat% (Set00.value 1 true 12)),
  (-383037572334904305,entryNat% (Set00.value 1 true 11)),
  (-28712601241861632480,entryNat% (Set00.value 1 true 10)),
  (-2296179463519105670229,entryNat% (Set00.value 1 true 9)),
  (-148533758877240557294063,entryNat% (Set00.value 1 true 8)),
  (-8685729655329701089992978,entryNat% (Set00.value 1 true 7)),
  (-482019312748470290001406056,entryNat% (Set00.value 1 true 6)),
  (-17921793442122927952830031960,entryNat% (Set00.value 1 true 5)),
  (-830387657675978264254282953915,entryNat% (Set00.value 1 true 4)),
  (-15052319753911325880381771846500,entryNat% (Set00.value 1 true 3)),
  (-499321352682674645806788006275918,entryNat% (Set00.value 1 true 2)),
  (-1802186367751749449551898285316132,entryNat% (Set00.value 1 true 1)),
  (-207954755812937089483615480471127,entryNat% (Set00.value 1 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_18,input1_17,input1_1]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P026
