import SphericalDesigns.Gram.Bounded
import SphericalDesigns.Gram.Flat

namespace SphericalDesigns.Construction.Gram.P005
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072

set_option Elab.async false
noncomputable def patch : Patch := ⟨1719,wideNat% "AAAEAwIBAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA",#[
  Patch.decode (wideNat% "gAAAAAAAAAAAAAFoAgRr+ADwC1qnuaSXgAAAAAAAAAAAAATrFwE6KSZG7xlT7b1Hf//////////////////////uxqEhcLhNf/////////////////////v66woYz6XNf////////////////////9d6zc3IZWZjf///////////////////9+YB2AtOgbYCf///////////////////vK8TgYLusWUYf//////////////////07dasO7kiAwiEf/////////////////+2p+T0m1oy8a+wf/////////////////ayCJgc8wndUYINf////////////////9E9dKZ8Vawy9cTUf///////////////++2/PJscubLI612ef///////////////8bbAjXZPTVR7H3T7f///////////////WwKjsAcpCWYQGwcUf//////////////+qVgeu9/ecJik+INPf///////////////dCkLhk2ynmVrXosmf///////////////Wb1W5pdYZl4hlgOXgAAAAAAAAAAAAAD6ZK7UD5Rt761t4ll3gAAAAAAAAAAAAANnyBn8xhRyk31dwuWpf//////////////////////0x7qDdjugf/////////////////////08WNUoWWuff////////////////////+WwcpqQLXKFf///////////////////+m6UK92yDMsVf///////////////////1HWcGQzNny6+f//////////////////4ZfmfF5VfBGqsf//////////////////QzGbW+YZc/3VBf/////////////////mfV2SSH/lW0VaNf////////////////+If6miDYUbzqqFLf////////////////ThMCFLdVtBAFqftf///////////////9vzOdY4bNCj4hk9ef///////////////kKNO1EhfXwq+GWW0f///////////////Lv/OOCkpheNUi4wJf///////////////4A3P8xBXwiXPT/RdgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "gAAAAAAAAAAAAABAWAVyyp61jpxoEA+9gAAAAAAAAAAAAADhBa4lEhCyTzKKAAAAf//////////////////////87R4VNOI2f/////////////////////9IRK/iqVRwf/////////////////////jExjnbmfnOf////////////////////o20pMQ4u4Y3f///////////////////8/x6cheqaA0wf//////////////////+BfpnU8Upqx3Nf//////////////////y6PipEJZfYqtwf/////////////////5Wtff3Sjo2Ebzgf/////////////////enhC0YIkVdm0crf////////////////0XouoHm44ex1+Yff////////////////XM84LX8nVQYKSXvf///////////////4oqZpK7i9NbJ9Yjxf///////////////wtZ4338NUK+25ivtf///////////////5wcim4rMcIb8SQsWf///////////////4knbuC/zGBGoUKPggAAAAAAAAAAAAAAsmQawRm49WtwaU10PgAAAAAAAAAAAAACbQ67LnRmrsDQAAAAAf//////////////////////+ATapbN+df/////////////////////+CF9PIYhQcf/////////////////////tSKCxhzIs/f////////////////////wJiImfY1gVgf///////////////////+EGu+oO0sMYbf//////////////////+pcCDpmhMeL7Nf//////////////////3mvOHW/uNZtJef/////////////////7dgXzPcMQCAO4Xf/////////////////qvxJNkYtTCI4txf////////////////4FeRFQU6nyzHoL7f////////////////mWmimEK/WGqaCuCf///////////////7C+Fbc0vD79lIjnff///////////////2tO+Er7bAOojg4+yf///////////////+lJorNpE+J+ssKaOgAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "gAAAAAAAAAAAAAAFrCWD2T3N+APq7mZfgAAAAAAAAAAAAAAT1jfY3W0VH9JFtNm5f///////////////////////urM3pgMrf//////////////////////v0F9dnjiSf/////////////////////9c9gmTy/Smf////////////////////99g03ksZZQWf////////////////////vEhhXfTrN5tf///////////////////02u04Y0tabNMf//////////////////+2NxM91TNP+RPf//////////////////aiGiu22hhHfpJf/////////////////9D07O6RypDfWv0f////////////////++bDSSY7rvPiVahf////////////////8aBhz5OvWIXXJBFf////////////////WecVYFq8+bOtdOUf///////////////+pzdAMqFhiAkQRe7f////////////////cy8FKFbW19lQI8af////////////////WGEDxHk2EL1poGbgAAAAAAAAAAAAAAD6wrRQf4+eEHblNr3gAAAAAAAAAAAAAANo+PylVnAamfx9A9zf///////////////////////0yvhB244f//////////////////////08j7jR90gf/////////////////////+W3t9RglXif////////////////////+m77UcUufdkf////////////////////1IEgjXgbFt7f///////////////////4Zn48MPFxj+Tf///////////////////Q2F4UHeD/yvcf//////////////////mfwYeIXbYvUTWf/////////////////+InL17WVZitQy+f/////////////////Th5B59reMlP1Fff////////////////9v7qaMdPUuDCulYf////////////////kKpzc/YCjRfM+ELf////////////////Ly74V4dSjdjieflf////////////////4B41Boa1GBadi7+gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA"),
  Patch.decode (wideNat% "gAAAAAAAAAAAAAAAFsjCrJzDCPjdQZhIgAAAAAAAAAAAAAAAT6yXC19FTId0152sf////////////////////////untu2f7f///////////////////////vwhB4Prlf//////////////////////9cce5EZ2Mf/////////////////////99D6nLFU+7f/////////////////////vBEpwyuQnif////////////////////00QdUZzbdsFf///////////////////+1+on8uAUh/Tf///////////////////aZxMJHKkVmzmf//////////////////9DOFmo1otriG3f/////////////////++McaxKSpmwAH7f/////////////////8ZRuYJKp01I3Gif/////////////////WVLhxVkxHyBZ+7f////////////////+phU9+ZeQbTTBTJf/////////////////cq13Ur+iF7Iowbf/////////////////V7JV+ARKqKgkpfgAAAAAAAAAAAAAAAD68RHjpivQxXj7aHgAAAAAAAAAAAAAAANpkW35np3unTwMpFf////////////////////////0y98dvmf///////////////////////08jOsvNZf//////////////////////+W5s34CMSf/////////////////////+m7yt41Yhvf/////////////////////1IQ0LoIWBgf////////////////////4Zm84KePRO9f////////////////////Q237WmuNd6Wf///////////////////mfsuPJ/Y1Uzmf//////////////////+IpCyOAshdJtlf//////////////////ThyJGsQMuNjDEf/////////////////9v9xYJsRSpWXFof/////////////////kKlqBT4Os101qwf/////////////////Lzp/tT0R8G6LeJf/////////////////4COiguXyUmtiC0gAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA")]⟩

theorem limit : patch.limits extent := by decide +kernel
noncomputable def input0_243 : List Patch.Pair := [
  (4853918003592399994324235911,entryNat% (Set60.value 3 false 16)),
  (16897264197530864197530864197,entryNat% (Set60.value 3 false 15)),
  (-769907368986,entryNat% (Set60.value 3 false 14)),
  (-48615561956519,entryNat% (Set60.value 3 false 13)),
  (-462227737926894,entryNat% (Set60.value 3 false 12)),
  (-25069777914066833,entryNat% (Set60.value 3 false 11)),
  (-195832629149212576,entryNat% (Set60.value 3 false 10)),
  (-8762048282676620355,entryNat% (Set60.value 3 false 9)),
  (-54351712539747426666,entryNat% (Set60.value 3 false 8)),
  (-1881915168982399890202,entryNat% (Set60.value 3 false 7)),
  (-8807117209525392467099,entryNat% (Set60.value 3 false 6)),
  (-210013711423110367530812,entryNat% (Set60.value 3 false 5)),
  (-680185206234846373252760,entryNat% (Set60.value 3 false 4)),
  (-8412478508037881377629520,entryNat% (Set60.value 3 false 3)),
  (-15774327702958717386836087,entryNat% (Set60.value 3 false 2)),
  (-2407334099751020291284812,entryNat% (Set60.value 3 false 1)),
  (0,entryNat% (Set60.value 3 false 0))]
noncomputable def input0_242 : List Patch.Pair := [
  (310426542300958747328114907895,entryNat% (Set60.value 2 false 16)),
  (1080687741015089163237311385459,entryNat% (Set60.value 2 false 15)),
  (-49289564295624,entryNat% (Set60.value 2 false 14)),
  (-3111347805496032,entryNat% (Set60.value 2 false 13)),
  (-29591296804760094,entryNat% (Set60.value 2 false 12)),
  (-1604427952681257116,entryNat% (Set60.value 2 false 11)),
  (-12536752294782542981,entryNat% (Set60.value 2 false 10)),
  (-560754183879341490285,entryNat% (Set60.value 2 false 9)),
  (-3479411177837975098404,entryNat% (Set60.value 2 false 8)),
  (-120438351230641807473450,entryNat% (Set60.value 2 false 7)),
  (-563792632263935873708866,entryNat% (Set60.value 2 false 6)),
  (-13440369321977689824865953,entryNat% (Set60.value 2 false 5)),
  (-43541812085174544564033192,entryNat% (Set60.value 2 false 4)),
  (-538379039053252750547361525,entryNat% (Set60.value 2 false 3)),
  (-1009774745366458566106814491,entryNat% (Set60.value 2 false 2)),
  (-154171908341935245831557378,entryNat% (Set60.value 2 false 1)),
  (0,entryNat% (Set60.value 2 false 0))]
noncomputable def input0_241 : List Patch.Pair := [
  (3533398443120931012842232175887,entryNat% (Set60.value 1 false 16)),
  (12301312000000000000000000000000,entryNat% (Set60.value 1 false 15)),
  (-561615671074915,entryNat% (Set60.value 1 false 14)),
  (-35439648698133476,entryNat% (Set60.value 1 false 13)),
  (-337162851014898881,entryNat% (Set60.value 1 false 12)),
  (-18275006508501170848,entryNat% (Set60.value 1 false 11)),
  (-142840956887684299237,entryNat% (Set60.value 1 false 10)),
  (-6387148079333093359923,entryNat% (Set60.value 1 false 9)),
  (-39642951662866496302498,entryNat% (Set60.value 1 false 8)),
  (-1371820022998590193340905,entryNat% (Set60.value 1 false 7)),
  (-6423514600624652887553167,entryNat% (Set60.value 1 false 6)),
  (-153088416204345926265961733,entryNat% (Set60.value 1 false 5)),
  (-496082046382094090421916798,entryNat% (Set60.value 1 false 4)),
  (-6132250582682634689739343393,entryNat% (Set60.value 1 false 3)),
  (-11504449429846700403592032334,entryNat% (Set60.value 1 false 2)),
  (-1757283827037502535512316274,entryNat% (Set60.value 1 false 1)),
  (0,entryNat% (Set60.value 1 false 0))]
noncomputable def input0_240 : List Patch.Pair := [
  (19838200484069922848423519869303,entryNat% (Set60.value 0 false 16)),
  (69069657968724279835390946502057,entryNat% (Set60.value 0 false 15)),
  (-3158095837119584,entryNat% (Set60.value 0 false 14)),
  (-199186610982917217,entryNat% (Set60.value 0 false 13)),
  (-1895889434953551227,entryNat% (Set60.value 0 false 12)),
  (-102712422570357109995,entryNat% (Set60.value 0 false 11)),
  (-803182063101635776834,entryNat% (Set60.value 0 false 10)),
  (-35897823590145444255060,entryNat% (Set60.value 0 false 9)),
  (-222903045002113855818431,entryNat% (Set60.value 0 false 8)),
  (-7710012352901811746548083,entryNat% (Set60.value 0 false 7)),
  (-36117057158386708947230389,entryNat% (Set60.value 0 false 6)),
  (-860396130167941156286584851,entryNat% (Set60.value 0 false 5)),
  (-2789225815666200835960451234,entryNat% (Set60.value 0 false 4)),
  (-34464893930883064289684789836,entryNat% (Set60.value 0 false 3)),
  (-64682602135001545676982350839,entryNat% (Set60.value 0 false 2)),
  (-9886822265029664796713159587,entryNat% (Set60.value 0 false 1)),
  (0,entryNat% (Set60.value 0 false 0))]
noncomputable def ins0 : Patch.Batch := [input0_243,input0_242,input0_241,input0_240]
theorem same0 : ins0 = patch.loadBatch bank false 304 := by decide +kernel
noncomputable def input1_243 : List Patch.Pair := [
  (7051374703226056891433064520,entryNat% (Set60.value 3 true 16)),
  (24657964303978052126200274348,entryNat% (Set60.value 3 true 15)),
  (-1194307393541,entryNat% (Set60.value 3 true 14)),
  (-71432790803739,entryNat% (Set60.value 3 true 13)),
  (-719322312761972,entryNat% (Set60.value 3 true 12)),
  (-36856000018034757,entryNat% (Set60.value 3 true 11)),
  (-305942837609297438,entryNat% (Set60.value 3 true 10)),
  (-12893676787716990203,entryNat% (Set60.value 3 true 9)),
  (-85340785442477170733,entryNat% (Set60.value 3 true 8)),
  (-2774195938287193527066,entryNat% (Set60.value 3 true 7)),
  (-13929496671010553978441,entryNat% (Set60.value 3 true 6)),
  (-310757980139832339332613,entryNat% (Set60.value 3 true 5)),
  (-1089558809630970172182110,entryNat% (Set60.value 3 true 4)),
  (-12593700817886241778982981,entryNat% (Set60.value 3 true 3)),
  (-26136751290883156248619831,entryNat% (Set60.value 3 true 2)),
  (-10678018491158341776929765,entryNat% (Set60.value 3 true 1)),
  (-12716643527261497426032033,entryNat% (Set60.value 3 true 0))]
noncomputable def input1_242 : List Patch.Pair := [
  (449417587153324989288591287903,entryNat% (Set60.value 2 true 16)),
  (1571632394908620027434842249657,entryNat% (Set60.value 2 true 15)),
  (-76196081171669,entryNat% (Set60.value 2 true 14)),
  (-4555966592960366,entryNat% (Set60.value 2 true 13)),
  (-45891375185791834,entryNat% (Set60.value 2 true 12)),
  (-2350646488098040810,entryNat% (Set60.value 2 true 11)),
  (-19518172560348094867,entryNat% (Set60.value 2 true 10)),
  (-822342407262595075252,entryNat% (Set60.value 2 true 9)),
  (-5444361911087860292529,entryNat% (Set60.value 2 true 8)),
  (-176933625947354774504887,entryNat% (Set60.value 2 true 7)),
  (-888622051520884926223372,entryNat% (Set60.value 2 true 6)),
  (-19819529683810870504106335,entryNat% (Set60.value 2 true 5)),
  (-69506017461174249579573179,entryNat% (Set60.value 2 true 4)),
  (-803197403573620320154299500,entryNat% (Set60.value 2 true 3)),
  (-1667273973482256429333014597,entryNat% (Set60.value 2 true 2)),
  (-680945976802002558777258214,entryNat% (Set60.value 2 true 1)),
  (-810565594595123101980786277,entryNat% (Set60.value 2 true 0))]
noncomputable def input1_241 : List Patch.Pair := [
  (5097843668493751598840540041149,entryNat% (Set60.value 1 true 16)),
  (17828094518912000000000000000000,entryNat% (Set60.value 1 true 15)),
  (-865186446253514,entryNat% (Set60.value 1 true 14)),
  (-51715873502047120,entryNat% (Set60.value 1 true 13)),
  (-521073705068398130,entryNat% (Set60.value 1 true 12)),
  (-26682520729590987209,entryNat% (Set60.value 1 true 11)),
  (-221614693867538870992,entryNat% (Set60.value 1 true 10)),
  (-9334455762832386744883,entryNat% (Set60.value 1 true 9)),
  (-61815568264243915347088,entryNat% (Set60.value 1 true 8)),
  (-2008371393193466940769056,entryNat% (Set60.value 1 true 7)),
  (-10089258954289889694496981,entryNat% (Set60.value 1 true 6)),
  (-224970098789093140523915745,entryNat% (Set60.value 1 true 5)),
  (-789141073035178961926543889,entryNat% (Set60.value 1 true 4)),
  (-9116992971593722180865259279,entryNat% (Set60.value 1 true 3)),
  (-18928789676768928489761526803,entryNat% (Set60.value 1 true 2)),
  (-7728499335089082723435214058,entryNat% (Set60.value 1 true 1)),
  (-9195261113892694313889913888,entryNat% (Set60.value 1 true 0))]
noncomputable def input1_240 : List Patch.Pair := [
  (28522762820726156446140376654999,entryNat% (Set60.value 0 true 16)),
  (99755376244266842249657064471879,entryNat% (Set60.value 0 true 15)),
  (-4848154227722163,entryNat% (Set60.value 0 true 14)),
  (-289660797413513779,entryNat% (Set60.value 0 true 13)),
  (-2919795124682267037,entryNat% (Set60.value 0 true 12)),
  (-149446931016612465150,entryNat% (Set60.value 0 true 11)),
  (-1241763027631704283880,entryNat% (Set60.value 0 true 10)),
  (-52281050644480142407548,entryNat% (Set60.value 0 true 9)),
  (-346358015489897581662288,entryNat% (Set60.value 0 true 8)),
  (-11248518427340088416304627,entryNat% (Set60.value 0 true 7)),
  (-56529297347562267059305260,entryNat% (Set60.value 0 true 6)),
  (-1260006539878173151656714850,entryNat% (Set60.value 0 true 5)),
  (-4421341344269570511273495301,entryNat% (Set60.value 0 true 4)),
  (-51061835776003088389916391660,entryNat% (Set60.value 0 true 3)),
  (-106046827759928188615990410417,entryNat% (Set60.value 0 true 2)),
  (-43278280992890380936923935962,entryNat% (Set60.value 0 true 1)),
  (-51455099283083218768179625065,entryNat% (Set60.value 0 true 0))]
noncomputable def ins1 : Patch.Batch := [input1_243,input1_242,input1_241,input1_240]
theorem same1 : ins1 = patch.loadBatch bank true 304 := by decide +kernel

noncomputable def data (e : Bool) : Patch.Batch := if e then ins1 else ins0
theorem prepared : patch.Prepared bank data := by
  intro e
  cases e
  · exact same0
  · exact same1

end
end SphericalDesigns.Construction.Gram.P005
