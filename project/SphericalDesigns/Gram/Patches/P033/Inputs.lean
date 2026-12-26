import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P033
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨347,wideNat% "AAAGBQQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAwAAAgABAAAA",#[
  Patch.decode (wideNat% "f///////////25OWcwZkgIghKw41MNaOf///////////wja7Wpq94Wogx+tteMWgf//////////////////3bMBSFRf3rFY2f/////////////////9eLGCOA4bumA83f/////////////////dbXJq4HKg3WfrJf////////////////3V8E/JJqBewRBP9f///////////////+dofjVW8gp0IpMerf///////////////ry8h6F/gidA2b1iBf//////////////9InSD1GmksG0JTFrjf//////////////islKngOVAm8QGQJ5Df/////////////84QwwkVGWh3gLD7Ly9f/////////////pUKv0zDdNl1Xi7GFUKf////////////+YGkMX7QOQi7Y/8WIKof////////////5EOnIzGow/oL1UrZqupf////////////voH8ReLyDUhO6lU9Ch2f////////////roMG83LEMSE6XdYfWzBf////////////+gM/rkABfI9zwvRu6DLf///////////27drqELdqaVbED1FqG7kf///////////wl4xJv1r6TkliJm0AAAAf//////////////////3fzjUh2QUZHytf/////////////////9fap3CCrZPNWB0f/////////////////dvc1LsVcPg+TtYf////////////////3ajpRhBH6GvSZukf///////////////+enget2oyIIZ3aCXf///////////////r+9r2oez1ri5FzKUf//////////////9KtG3fBh6dRJDg2suf//////////////jA4z4tgmiF9vm7bRVf/////////////87AFpbZHaNQ7rXzTRuf/////////////pn/HvKJmZZH0l66hM6f////////////+aAT6bb8qvn7LIwOVNGf////////////5NUwDU/TC/11qua8xgZf////////////wJfArR09yzAqA8ZWxCaf////////////s3D2Ol6d6qJY0aPvbcSgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f///////////+hH9mKj2cBJB96wVToVMf///////////5QqyN0D6qL030hh/1y4ef////////////////////UUntjESviQNf///////////////////r1ijQMRorHPof//////////////////4vFq23smwD0ybf/////////////////9KBH0KYGDiA3+bf/////////////////I608W40lX1hC7ff////////////////uZQXonaqg4JG2TQf///////////////7rYaIXJq5AsNAlhzf//////////////+70N9XUMvvydM79O6f//////////////zKkd+AMmEiWe8xQKFf/////////////9yR2Bdwa2GYTBWSDEkf/////////////tkPlQDRyPL0QBqoRpxf////////////+Lx+lzUTumg3ZYFoI7pf////////////35/t3FB0Li0oR5knonGf////////////yypZDa4INPf2xRmSMKGf/////////////bYiDX/zOfGwhUg71Gsf///////////+horyEA+8JJCUojVHyz6f///////////5Rk7+J6zMHRA+PYPYAAAf////////////////////UlSlE5bKpvPf///////////////////r8qi/11HNPV0f//////////////////4x719IiHZWHr4f/////////////////9LDdW4rx0qqpUPf/////////////////JRL2/xKV9GZKX4f////////////////uf+maaWuxQf26z4f///////////////7tOjLe7yvBIPK6bqf//////////////+8QOY9uxzG4xAe68Bf//////////////zQg5ho4snUUFXWRF4f/////////////9zT3a3S6us+yu41YIRf/////////////tuJyjOXQNy3Sq45QJyf////////////+M4O1AZS08sSlGlwizqf////////////4ANhH1hwZ3Q6eZ+xr53f////////////zGzLNcU9IjVGBqh/XCDgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f///////////+X5/UTBKaxy7DFUgG81kf///////////5aAswXjbbAXC1JXjnv65f///////////////////1J6fQ32/AVgtf//////////////////78J66Nn5RI62Ef/////////////////+xTzF/yvf5FwwXf/////////////////m9/XCpQKsIreejf////////////////5lujqyHYcicvfgwf///////////////+VbYsagSIKtkOhMDf///////////////pkzYc0lzZf5jwULCf//////////////7ht2wWrTI+Op1vZwuf//////////////QwKN1ybIV6vKtnSTSf/////////////5fD8S2C4+T1/Zb85quf/////////////Op7U1+y6uvhiwfNeY/f////////////8PAARUMV33zBFCutWkgf////////////vxCPjYUnjwy0Ezi8Y7ff////////////upm3uXhsbcTxOQqwyGbf/////////////ecDSM7MgoggWmnj+4Uf///////////+YiolUS+m03kl2g0hd4Hf///////////5bB1NiX+3dfWdCX/sAAAf///////////////////1OnbIf1qWlNrf//////////////////790y8+wiJySa8f/////////////////+x2acFoJb9cnkbf/////////////////nIerUMPDGIwNjOf////////////////5omKPymFEdQtS/ef///////////////+WJXGXIOVTQaZlTQf///////////////pvEU6c16oYOk0s4if//////////////7jvXdXLAC9mfrbEyPf//////////////RGkxDOUKBXhqk3Jp6f/////////////5iRWlFM432zTtS2Gg4f/////////////PDIgPbcJ6cjQhhZ4+Tf////////////8RPZFj03JZbyuLQ1d78f////////////v7XGdaTAzNN3qK4fglQf////////////vBnaeD0LXPEDx0x9i6KgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f///////////+XSY5nrmwvynPfORc025f///////////+nfUtbjkODYptwrpAAAAgAAAAAAAAAAAAAAAAAAAAtRAY7JXn/Q1f///////////////////8mHHJio/3BgBgAAAAAAAAAAAAAAAAAAGM/ri+6rHP2Bcf//////////////////ZaIvtQDYpE8n3gAAAAAAAAAAAAAAAAAnOK6LMvJ9+DnVKf////////////////79fY6HQlIWRFMA/gAAAAAAAAAAAAAAACmly6bz8yYHs9JDrf///////////////wTSJcwpTCFRBN4wVgAAAAAAAAAAAAAAGpaNLN6weIWp5lynJf//////////////hMdb2ZNm43qAiCCsZgAAAAAAAAAAAAAIXere11/qA+J240yBVf/////////////rPCIvZyESo4GML1q2qgAAAAAAAAAAAADSHbracfiaKp92a90L4gAAAAAAAAAAAABJygEHxFL4e5rY8POVpf//////////////wsxbTYBFJUr64DXPkf///////////+YYxdAoaD0aMwnSlB2kDf///////////+nTDTeElBpKJChORgAAAgAAAAAAAAAAAAAAAAAAAAusmLWaXTXehf///////////////////9XIwZOBivhNWgAAAAAAAAAAAAAAAAAAGXRUCEr9LyfJxf//////////////////enKcXRrFXfwSwgAAAAAAAAAAAAAAAAAoCjf8i49OliDxFf////////////////8WLlktXl7mn2Y1ygAAAAAAAAAAAAAAACpWUj+T4tFZNhir6f///////////////xd8w2+Z+AWm9aSwIgAAAAAAAAAAAAAAGu6RlUKuQ9Ap41THaf//////////////jG6OAD+dnGM0vWsvggAAAAAAAAAAAAAIc0iuH3S7T76O6N8/xf/////////////saqmii+XsIVk+5Tm3zgAAAAAAAAAAAADTuzwwpv+T0RdkKdXavgAAAAAAAAAAAABKF8Vu+KNPRY0E7GLGxgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f///////////+UJadYxcSxCz+YaMHsGFf///////////+kmbzgCVlxYn+1vTgAAAgAAAAAAAAAAAAAAAAAAAAsGXbY0UR6skf///////////////////9TFwh8wzR9MBgAAAAAAAAAAAAAAAAAAGEvVN+IUfniTif//////////////////fJkIZ83jvKqOjgAAAAAAAAAAAAAAAAAmlKt2B4NqeEHZWf////////////////8cln7NLLXrWZOb/gAAAAAAAAAAAAAAACkcGgx3oMfKP/kujf///////////////x70hfN6HRdcuo2jdgAAAAAAAAAAAAAAGkoUXpJKf3rQ9+UACf//////////////kKFTwDMyZxv/mvwt8gAAAAAAAAAAAAAIQ/+9jLFs+1o0Dnq1of/////////////tSGs93+oN4d4ygOxC/gAAAAAAAAAAAADOs3H5lREWd96Qk/jB1gAAAAAAAAAAAABJ/+YuullcqCNUr4V9dgAAAAAAAAAAAAAAF3ZmwSwhojBbYwk2Of///////////+VTzsn6yJlYFckQc602Af///////////+kZ3YX9EuVQIzKH4AAAAgAAAAAAAAAAAAAAAAAAAAtbMdA5Y8T4of///////////////////+BylV1tM/3utgAAAAAAAAAAAAAAAAAAGOYb38gjfvalVf//////////////////kLEs7f7E9lImLgAAAAAAAAAAAAAAAAAnW8KxgKz7AyEeBf////////////////80tCNz7Z/DKx023gAAAAAAAAAAAAAAACnFv9Ko7Qiqc0RqHf///////////////zFZk7Jx3FYPntMQsgAAAAAAAAAAAAAAGp92dpVhdqe8SlrqQf//////////////mDUmsrA1MvE4dYiZhgAAAAAAAAAAAAAIWNRR/d9hkszSIR+lnf/////////////uc0vlIOJSF0WtcHfycgAAAAAAAAAAAADQQysRUJUtsQuwOjR3agAAAAAAAAAAAABKGpZDkh1u1LEejz8x0gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "f///////////+RJNiXBfacB3DI7fYVgrf///////////+hYkTrrAAEA5Fwc9AAAAgAAAAAAAAAAAAAAAAAAAArWbCDhutzGof///////////////////+GjXQRuOrWzjgAAAAAAAAAAAAAAAAAAF/qT8plKq9s8of//////////////////ln5Xy3qnnwvwXgAAAAAAAAAAAAAAAAAmNNaZ4WhGEfm9If////////////////8/fxkgXbTwlsfECgAAAAAAAAAAAAAAACjOijyPtU62afS+jf///////////////zw3HFylmjcWaMMH+gAAAAAAAAAAAAAAGh085M5EIkWNWhA9Tf//////////////nc0ptFn9naA12k5pFgAAAAAAAAAAAAAIMoxwXpceAmYWBhNwgf/////////////vhT/MTFYvt0T3LhJSSgAAAAAAAAAAAADMEyT8yNIf/qqq4EVrMgAAAAAAAAAAAABKXvphbznhAeXVDCk+TgAAAAAAAAAAAAAAe1N3A6wCb08HhMzZsf///////////+SXgALO5sute1vPVQIjcf///////////+hLqHvoLlHEsxm+LAAAAgAAAAAAAAAAAAAAAAAAAAsk4u8BwgkGlf///////////////////+y/rcycY5Uf9gAAAAAAAAAAAAAAAAAAGIsW/U+dZKqTZf//////////////////qdwh0lhAlazczgAAAAAAAAAAAAAAAAAm8ZI67DG+sLfzFf////////////////9W/gNHPrOaQvRAOgAAAAAAAAAAAAAAAClxG/yzHqbtAHKXCf///////////////05Idvu5w9ODtXHangAAAAAAAAAAAAAAGm/Ek67ASUSgXPrSIf//////////////pUY5wQVbex7agMTmbgAAAAAAAAAAAAAIRsKZehiS1xP42KW/Bf/////////////wqyJx4NqRSFuPywPk9gAAAAAAAAAAAADNkmGN1gdfOZ7wr9Zz+gAAAAAAAAAAAABKPm42G+YwSI9JkgNjCgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_33 : List Patch.Pair := [
  (-35577881528730826391382255757915940,entryNat% (Set08.value 1 false 16)),
  (-30770148801478464000000000000000000,entryNat% (Set08.value 1 false 15)),
  (51393033582934114725,entryNat% (Set08.value 1 false 14)),
  (-88780740217479542787,entryNat% (Set08.value 1 false 13)),
  (28975637395723118093529,entryNat% (Set08.value 1 false 12)),
  (-101696290801515064772813,entryNat% (Set08.value 1 false 11)),
  (11769992234546374627949765,entryNat% (Set08.value 1 false 10)),
  (-51079461943466937077133298,entryNat% (Set08.value 1 false 9)),
  (3206406546418270522155247042,entryNat% (Set08.value 1 false 8)),
  (-13750181801605913183271487833,entryNat% (Set08.value 1 false 7)),
  (523630677083287169806567912584,entryNat% (Set08.value 1 false 6)),
  (-1797007254455821430431333402213,entryNat% (Set08.value 1 false 5)),
  (41966368459837405680099301879745,entryNat% (Set08.value 1 false 4)),
  (-77739969426923507945087610848963,entryNat% (Set08.value 1 false 3)),
  (1042372867997722670641276941343998,entryNat% (Set08.value 1 false 2)),
  (376461141377733183203280846641346,entryNat% (Set08.value 1 false 1)),
  (0,entryNat% (Set08.value 1 false 0))]
noncomputable def input0_32 : List Patch.Pair := [
  (-34623047918048396970489468167697024,entryNat% (Set08.value 0 false 16)),
  (-29724554153710080000000000000000000,entryNat% (Set08.value 0 false 15)),
  (52371361771755224616,entryNat% (Set08.value 0 false 14)),
  (-145509800535811720275,entryNat% (Set08.value 0 false 13)),
  (29395388817459573008725,entryNat% (Set08.value 0 false 12)),
  (-131409183714131156104821,entryNat% (Set08.value 0 false 11)),
  (11895358443418777750620033,entryNat% (Set08.value 0 false 10)),
  (-61442546811229172808593993,entryNat% (Set08.value 0 false 9)),
  (3231987411781527060599609991,entryNat% (Set08.value 0 false 8)),
  (-15988776288868693256270724052,entryNat% (Set08.value 0 false 7)),
  (527320888793503500074732665488,entryNat% (Set08.value 0 false 6)),
  (-2055819853237530041487537854879,entryNat% (Set08.value 0 false 5)),
  (42324266268605378510242825365863,entryNat% (Set08.value 0 false 4)),
  (-88987161450387442322955951014756,entryNat% (Set08.value 0 false 3)),
  (1056015703308926396502163822812634,entryNat% (Set08.value 0 false 2)),
  (375751186833776512092470495923316,entryNat% (Set08.value 0 false 1)),
  (0,entryNat% (Set08.value 0 false 0))]
noncomputable def input0_31 : List Patch.Pair := [
  (-33624317030417809824820593102984957,entryNat% (Set07.value 3 false 16)),
  (-28785548042966176000000000000000000,entryNat% (Set07.value 3 false 15)),
  (53837768714095523745,entryNat% (Set07.value 3 false 14)),
  (-194685997376707095722,entryNat% (Set07.value 3 false 13)),
  (30051259889110429069937,entryNat% (Set07.value 3 false 12)),
  (-157670728172212957805392,entryNat% (Set07.value 3 false 11)),
  (12101322304533551118826565,entryNat% (Set07.value 3 false 10)),
  (-70667441975558484730999438,entryNat% (Set07.value 3 false 9)),
  (3275681609959033199869176570,entryNat% (Set07.value 3 false 8)),
  (-17989794391648452833990595576,entryNat% (Set07.value 3 false 7)),
  (533441414203711297631326384602,entryNat% (Set07.value 3 false 6)),
  (-2289062957983606996966593344544,entryNat% (Set07.value 3 false 5)),
  (42848252235175048125724677885937,entryNat% (Set07.value 3 false 4)),
  (-99299376843307135829183638376973,entryNat% (Set07.value 3 false 3)),
  (1073605680169581480001164081985199,entryNat% (Set07.value 3 false 2)),
  (375695415277746518221734362526129,entryNat% (Set07.value 3 false 1)),
  (0,entryNat% (Set07.value 3 false 0))]
noncomputable def input0_8 : List Patch.Pair := [
  (-33574313775971236209276741878424057,entryNat% (Set02.value 0 false 16)),
  (-136613024637059124000000000000000000,entryNat% (Set02.value 0 false 15)),
  (-794805639440188681365,entryNat% (Set02.value 0 false 14)),
  (-19049957057685372721476,entryNat% (Set02.value 0 false 13)),
  (-369051973480557423986405,entryNat% (Set02.value 0 false 12)),
  (-7515743892083078584018738,entryNat% (Set02.value 0 false 11)),
  (-123130227599319340698751010,entryNat% (Set02.value 0 false 10)),
  (-2047509023155970267812571952,entryNat% (Set02.value 0 false 9)),
  (-27562201001166579675184312798,entryNat% (Set02.value 0 false 8)),
  (-351896708998108964661306307441,entryNat% (Set02.value 0 false 7)),
  (-3715584832097967203877742929286,entryNat% (Set02.value 0 false 6)),
  (-32778977551222402562898839181256,entryNat% (Set02.value 0 false 5)),
  (-248211306003803060854619765239917,entryNat% (Set02.value 0 false 4)),
  (-1210654495337692542179891634381060,entryNat% (Set02.value 0 false 3)),
  (-5215819626271946295568698798372528,entryNat% (Set02.value 0 false 2)),
  (-5508622143575774426519827861066102,entryNat% (Set02.value 0 false 1)),
  (0,entryNat% (Set02.value 0 false 0))]
noncomputable def input0_5 : List Patch.Pair := [
  (-30622969715855467769701380973974278,entryNat% (Set01.value 1 false 16)),
  (-139680203534621800000000000000000000,entryNat% (Set01.value 1 false 15)),
  (-50056783844011762737,entryNat% (Set01.value 1 false 14)),
  (-1479584756252493417100,entryNat% (Set01.value 1 false 13)),
  (-34094375685114928006408,entryNat% (Set01.value 1 false 12)),
  (-854493125474981961362161,entryNat% (Set01.value 1 false 11)),
  (-16541574726247006057749000,entryNat% (Set01.value 1 false 10)),
  (-338505839869231078735893256,entryNat% (Set01.value 1 false 9)),
  (-5314876235787302300942620950,entryNat% (Set01.value 1 false 8)),
  (-83866088529483239313805431039,entryNat% (Set01.value 1 false 7)),
  (-1009522715989357814565103398536,entryNat% (Set01.value 1 false 6)),
  (-11146578079899728104902850412015,entryNat% (Set01.value 1 false 5)),
  (-92684830894750166767492245683598,entryNat% (Set01.value 1 false 4)),
  (-583734744956006237966031235437334,entryNat% (Set01.value 1 false 3)),
  (-2595077459556063366207996765487497,entryNat% (Set01.value 1 false 2)),
  (-4184263069507400909974700298506109,entryNat% (Set01.value 1 false 1)),
  (0,entryNat% (Set01.value 1 false 0))]
noncomputable def input0_3 : List Patch.Pair := [
  (-188394773320613813795788693706346780,entryNat% (Set00.value 3 false 16)),
  (-320011964479654656000000000000000000,entryNat% (Set00.value 3 false 15)),
  (-40154466801640598635347,entryNat% (Set00.value 3 false 14)),
  (-758334281210012101156748,entryNat% (Set00.value 3 false 13)),
  (-10354022346119549959980200,entryNat% (Set00.value 3 false 12)),
  (-166058971909626002176107612,entryNat% (Set00.value 3 false 11)),
  (-1883655276212030550699040617,entryNat% (Set00.value 3 false 10)),
  (-24778843200258783768413261164,entryNat% (Set00.value 3 false 9)),
  (-224432585151770581186247431378,entryNat% (Set00.value 3 false 8)),
  (-2296517833764566390309181868971,entryNat% (Set00.value 3 false 7)),
  (-15607838780397742282255809825682,entryNat% (Set00.value 3 false 6)),
  (-113455817007963623440106799885510,entryNat% (Set00.value 3 false 5)),
  (-517176793856980894577942472338618,entryNat% (Set00.value 3 false 4)),
  (-2204067995652965237149140102473703,entryNat% (Set00.value 3 false 3)),
  (-5144204526759647919726625150005094,entryNat% (Set00.value 3 false 2)),
  (-6211183125610607731660541694986478,entryNat% (Set00.value 3 false 1)),
  (0,entryNat% (Set00.value 3 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_33,input0_32,input0_31,input0_8,input0_5,input0_3]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_33 : List Patch.Pair := [
  (-35974851533067852064407096953579477,entryNat% (Set08.value 1 true 16)),
  (-30704691560480448000000000000000000,entryNat% (Set08.value 1 true 15)),
  (49979550328142901672,entryNat% (Set08.value 1 true 14)),
  (-140019374103125463837,entryNat% (Set08.value 1 true 13)),
  (28309193969060789276456,entryNat% (Set08.value 1 true 12)),
  (-124560057786483267666921,entryNat% (Set08.value 1 true 11)),
  (11547175723488827938860872,entryNat% (Set08.value 1 true 10)),
  (-58180619785369503893688062,entryNat% (Set08.value 1 true 9)),
  (3157272978857241564042571683,entryNat% (Set08.value 1 true 8)),
  (-15148109267402485750511386114,entryNat% (Set08.value 1 true 7)),
  (517245226677341399664027766611,entryNat% (Set08.value 1 true 6)),
  (-1945023311063546851190930957755,entryNat% (Set08.value 1 true 5)),
  (41566037175670858891809226284064,entryNat% (Set08.value 1 true 4)),
  (-83560968277676395800594906573678,entryNat% (Set08.value 1 true 3)),
  (1034782085322680329626415227034316,entryNat% (Set08.value 1 true 2)),
  (377105811747518663873917409185683,entryNat% (Set08.value 1 true 1)),
  (2442723781145583545168258348652,entryNat% (Set08.value 1 true 0))]
noncomputable def input1_32 : List Patch.Pair := [
  (-35000272061844893092118994220039803,entryNat% (Set08.value 0 true 16)),
  (-29660821130334240000000000000000000,entryNat% (Set08.value 0 true 15)),
  (50843226970920561444,entryNat% (Set08.value 0 true 14)),
  (-199351688194451582207,entryNat% (Set08.value 0 true 13)),
  (28683916347907787072738,entryNat% (Set08.value 0 true 12)),
  (-155132354554115673906269,entryNat% (Set08.value 0 true 11)),
  (11660313570742033770903126,entryNat% (Set08.value 0 true 10)),
  (-68731098206390004618041601,entryNat% (Set08.value 0 true 9)),
  (3180714584283487572038929315,entryNat% (Set08.value 0 true 8)),
  (-17412000438384442376237913891,entryNat% (Set08.value 0 true 7)),
  (520714685303771693482073735170,entryNat% (Set08.value 0 true 6)),
  (-2205906466633640169762633872516,entryNat% (Set08.value 0 true 5)),
  (41911677886639414610034023116136,entryNat% (Set08.value 0 true 4)),
  (-94907041267605890303862434492225,entryNat% (Set08.value 0 true 3)),
  (1048098373243721034850485583884405,entryNat% (Set08.value 0 true 2)),
  (375222580137641140333715038232413,entryNat% (Set08.value 0 true 1)),
  (464722797912852665185035505038,entryNat% (Set08.value 0 true 0))]
noncomputable def input1_31 : List Patch.Pair := [
  (-33981204484887081383872355413832263,entryNat% (Set07.value 3 true 16)),
  (-28723321797614528000000000000000000,entryNat% (Set07.value 3 true 15)),
  (52187822099594736693,entryNat% (Set07.value 3 true 14)),
  (-251208774926987421695,entryNat% (Set07.value 3 true 13)),
  (29293061133542182838364,entryNat% (Set07.value 3 true 12)),
  (-182243748662508255983113,entryNat% (Set07.value 3 true 11)),
  (11853944812956501591094602,entryNat% (Set07.value 3 true 10)),
  (-78129715571432246167158721,entryNat% (Set07.value 3 true 9)),
  (3222329970761383997596799211,entryNat% (Set07.value 3 true 8)),
  (-19434042389797109473173074923,entryNat% (Set07.value 3 true 7)),
  (526631411819164672898761173449,entryNat% (Set07.value 3 true 6)),
  (-2440648398773033299003991119079,entryNat% (Set07.value 3 true 5)),
  (42425046208487048263985540571221,entryNat% (Set07.value 3 true 4)),
  (-105291583032241984419453234401878,entryNat% (Set07.value 3 true 3)),
  (1065415365443908303738097536287480,entryNat% (Set07.value 3 true 2)),
  (374155077192264566130253225583977,entryNat% (Set07.value 3 true 1)),
  (-1212225188910716178030837009436,entryNat% (Set07.value 3 true 0))]
noncomputable def input1_8 : List Patch.Pair := [
  (-33780407296378705493358719342490268,entryNat% (Set02.value 0 true 16)),
  (-136943283727991266275047691062935879,entryNat% (Set02.value 0 true 15)),
  (-800226810656576153555,entryNat% (Set02.value 0 true 14)),
  (-19173176322538117812860,entryNat% (Set02.value 0 true 13)),
  (-371606092572282631812073,entryNat% (Set02.value 0 true 12)),
  (-7565278327698486119766109,entryNat% (Set02.value 0 true 11)),
  (-123997267237519866634307536,entryNat% (Set02.value 0 true 10)),
  (-2061404139917778213646232829,entryNat% (Set02.value 0 true 9)),
  (-27760750363801789917627858238,entryNat% (Set02.value 0 true 8)),
  (-354401815839391728411521213394,entryNat% (Set02.value 0 true 7)),
  (-3743333067652886291134086830894,entryNat% (Set02.value 0 true 6)),
  (-33033263684156304215850374423890,entryNat% (Set02.value 0 true 5)),
  (-250208323749170036207507307370945,entryNat% (Set02.value 0 true 4)),
  (-1222014843689278769659273366116064,entryNat% (Set02.value 0 true 3)),
  (-5268178184773523428381416294871329,entryNat% (Set02.value 0 true 2)),
  (-5630359613656705660616521954418277,entryNat% (Set02.value 0 true 1)),
  (-170178027183565743734592906465772,entryNat% (Set02.value 0 true 0))]
noncomputable def input1_5 : List Patch.Pair := [
  (-30788888216845978451129487741516468,entryNat% (Set01.value 1 true 16)),
  (-139975071371245793276358036447351266,entryNat% (Set01.value 1 true 15)),
  (-50357080386535807987,entryNat% (Set01.value 1 true 14)),
  (-1487799250061618285592,entryNat% (Set01.value 1 true 13)),
  (-34304407320232767566693,entryNat% (Set01.value 1 true 12)),
  (-859387902786006857580645,entryNat% (Set01.value 1 true 11)),
  (-16647157708230128488403233,entryNat% (Set01.value 1 true 10)),
  (-340537547885314021574089520,entryNat% (Set01.value 1 true 9)),
  (-5350582279098586880089630605,entryNat% (Set01.value 1 true 8)),
  (-84407817635114167746557914182,entryNat% (Set01.value 1 true 7)),
  (-1016881313507049533405738499451,entryNat% (Set01.value 1 true 6)),
  (-11228309141696729132624386707164,entryNat% (Set01.value 1 true 5)),
  (-93469942130974749674416616957327,entryNat% (Set01.value 1 true 4)),
  (-589300817467384291440150527832343,entryNat% (Set01.value 1 true 3)),
  (-2626594499159186608044279987271226,entryNat% (Set01.value 1 true 2)),
  (-4286450261856746067306144536673658,entryNat% (Set01.value 1 true 1)),
  (-185668657691048174642113759194708,entryNat% (Set01.value 1 true 0))]
noncomputable def input1_3 : List Patch.Pair := [
  (-189121549731170395039601205495933298,entryNat% (Set00.value 3 true 16)),
  (-320812311403449809763147621150964320,entryNat% (Set00.value 3 true 15)),
  (-40495191823670119213514,entryNat% (Set00.value 3 true 14)),
  (-764204755983286906908873,entryNat% (Set00.value 3 true 13)),
  (-10448888777443357214770487,entryNat% (Set00.value 3 true 12)),
  (-167454747535749968622775299,entryNat% (Set00.value 3 true 11)),
  (-1902700239543586569127147605,entryNat% (Set00.value 3 true 10)),
  (-25011306157359829840842237823,entryNat% (Set00.value 3 true 9)),
  (-227021139265460580657258538269,entryNat% (Set00.value 3 true 8)),
  (-2321656620749617050615992508861,entryNat% (Set00.value 3 true 7)),
  (-15824882328522958759482763723587,entryNat% (Set00.value 3 true 6)),
  (-115025987500971228076418882054902,entryNat% (Set00.value 3 true 5)),
  (-526822475533546089441432598707544,entryNat% (Set00.value 3 true 4)),
  (-2250189821880952311342677330842711,entryNat% (Set00.value 3 true 3)),
  (-5313362104666374887072612041349002,entryNat% (Set00.value 3 true 2)),
  (-6611106187956265484212300522099519,entryNat% (Set00.value 3 true 1)),
  (-485748259693587978714009112436533,entryNat% (Set00.value 3 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_33,input1_32,input1_31,input1_8,input1_5,input1_3]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P033
