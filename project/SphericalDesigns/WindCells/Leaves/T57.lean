import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B57
namespace SphericalDesigns.Mask.Sample.B57
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b570
 | 1=>b571
 | 2=>b572
 | 3=>b573
 | 4=>b574
 | 5=>b575
 | _=>b576
theorem fromOriginal (g:Nat)(hg:g<7):checked 115 g (bs g)=true:=by
 interval_cases g
 · exact b570_check
 · exact b571_check
 · exact b572_check
 · exact b573_check
 · exact b574_check
 · exact b575_check
 · exact b576_check
def t0 : Nat→ZBox
 | 0=>⟨0x3cdd79ebb45ea1e5,0x42b74c07835359bf⟩
 | 1=>⟨0xe6ca0d8424a5c42e,0xe77d69342780fff9⟩
 | 2=>⟨0x116cdf3a4b568,0x1ac7bc0967f43d⟩
 | 3=>⟨0x3543b07576c32af8,0x3a9948476967d3f4⟩
 | 4=>⟨0xca76569feddcb74a,0xcaec576469a6911f⟩
 | 5=>⟨-0x36e8a6df3947482bb,-0x2e8950fc9a55da318⟩
 | _=>⟨0x6f7b179321216291,0x74df5ce62df9742f⟩
theorem t0_verified : guard false (interval 9120 9126 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9120 9126) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 115 9120 9126).lo ∧ 100*(frac 115 9120 9126).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x3c4080303e8d24b7,0x4217cb08bf6358b0⟩
 | 1=>⟨0xe6e042632809157d,0xe7935f037ded97d4⟩
 | 2=>⟨0x4df6e8f7d445e,0x1bfe8f26016c37⟩
 | 3=>⟨0x34b0b49233837248,0x3a0416a58b000c24⟩
 | 4=>⟨0xca67e017476cc840,0xcadd2744dbbf649d⟩
 | 5=>⟨-0x3793d6ab6cb5f8ee0,-0x2f5ee5cd998074cdf⟩
 | _=>⟨0x6fe3578741ee6558,0x74eeb5f1bf4c80ec⟩
theorem t1_verified : guard false (interval 9126 9132 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9126 9132) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 115 9126 9132).lo ∧ 100*(frac 115 9126 9132).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x3ba0fd248c8fe03d,0x41762fe1ab6eeaee⟩
 | 1=>⟨0xe6f67cafcf8fc341,0xe7a965fdd3aea190⟩
 | 2=>⟨0x87b6dba40a6e4,0x1d044800211c07⟩
 | 3=>⟨0x341bb1cf8a4a45fc,0x396d3fbb8980931a⟩
 | 4=>⟨0xca5973a93deddd8d,0xcace0a57c17b7713⟩
 | 5=>⟨-0x3844f65af59547b7b,-0x303a10c91c33499e4⟩
 | _=>⟨0x704f7880c5b0d6ac,0x7503576433919452⟩
theorem t2_verified : guard false (interval 9132 9138 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9132 9138) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 115 9132 9138).lo ∧ 100*(frac 115 9132 9138).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x3afee2d5601a815b,0x40d265a1ce045f58⟩
 | 1=>⟨0xe70cbda6efb314db,0xe7bf7eaa3ac56d1c⟩
 | 2=>⟨0xbe472bfe9dc99,0x1eaf5a18019cfb⟩
 | 3=>⟨0x33849cca14c66890,0x38d4b23d1221cdc1⟩
 | 4=>⟨0xca4b11d5bd41ebea,0xcabf015e2b077a24⟩
 | 5=>⟨-0x38faf60608f65e211,-0x311a5d7166346a976⟩
 | _=>⟨0x70bf0a294a1b897d,0x751bdb7499446ee8⟩
theorem t3_verified : guard false (interval 9138 9144 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9138 9144) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 115 9138 9144).lo ∧ 100*(frac 115 9138 9144).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x3a5a255f6d87d2bb,0x402c5a5cdb89d327⟩
 | 1=>⟨0xe7230646f73252f7,0xe7d5a969b13e62c2⟩
 | 2=>⟨0xf13ee76eef068,0x205700d0cd48dd⟩
 | 3=>⟨0x32eb6bf6ca97b4d6,0x383a5f8a11ff4b21⟩
 | 4=>⟨0xca3cbadb31f02701,0xcab00d038e9d27b4⟩
 | 5=>⟨-0x39b4ace6b48ccf3f8,-0x31ff38d8df2558e1a⟩
 | _=>⟨0x71316e06bc6ac86a,0x7536b5aa159144c6⟩
theorem t4_verified : guard false (interval 9144 9150 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9144 9150) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 115 9144 9150).lo ∧ 100*(frac 115 9144 9150).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x39b2bb4b06538d41,0x3f83ff796a6d686b⟩
 | 1=>⟨0xe73957484dd47d6b,0xe7ebe66e4f7ab557⟩
 | 2=>⟨0x1203da4a929fca,0x21cb6f9cff6739⟩
 | 3=>⟨0x325017f18932ebb4,0x379e3bf14a0b2798⟩
 | 4=>⟨0xca2e6eb02d40c739,0xcaa12dd6412f93ad⟩
 | 5=>⟨-0x3a70d9bd15f3426bf,-0x32e7f18244ea40e37⟩
 | _=>⟨0x71a5d6b1c0d35eb5,0x755232f7f7223384⟩
theorem t5_verified : guard false (interval 9150 9156 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9150 9156) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 115 9150 9156).lo ∧ 100*(frac 115 9150 9156).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x39089de74df5f884,0x3ed949fea2e27c29⟩
 | 1=>⟨0xe74fb115b328256d,0xe80235b266cf6116⟩
 | 2=>⟨0x14aec7dcbb0057,0x23052801cc178e⟩
 | 3=>⟨0x31b29bcae74b67a7,0x37003ef1b89271c9⟩
 | 4=>⟨0xca202cfd26193291,0xca92643fd5d21698⟩
 | 5=>⟨-0x3b2e23733a1863199,-0x33d3b7782322f8d69⟩
 | _=>⟨0x721b4768a1bdefea,0x756c7a4a21415c01⟩
theorem t6_verified : guard false (interval 9156 9162 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9156 9162) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 115 9156 9162).lo ∧ 100*(frac 115 9156 9162).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x385bc9a44716e18d,0x3e2c32e02817b666⟩
 | 1=>⟨0xe76613c4b29f9651,0xe81896efa39a4b19⟩
 | 2=>⟨0x170fef1f9cc240,0x23f57894010bea⟩
 | 3=>⟨0x3112f554b97f3ea5,0x3660637a30c4a3f7⟩
 | 4=>⟨0xca11f51669d61866,0xca83b07d73ef571c⟩
 | 5=>⟨-0x3beb1a01fbe9040f4,-0x34c19c9de85982e27⟩
 | _=>⟨0x72909405104030cb,0x75838d85cc3fa5ec⟩
theorem t7_verified : guard false (interval 9162 9168 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9162 9168) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 115 9162 9168).lo ∧ 100*(frac 115 9162 9168).hi≤129*s:=by decide +kernel
def t8 : Nat→ZBox
 | 0=>⟨0x38055586bf44e424,0x3d776284c5736048⟩
 | 1=>⟨0xe77c92667c894bc1,0xe823c76bc7313f30⟩
 | 2=>⟨0x192fc527efb8b9,0x23ee6196d10744⟩
 | 3=>⟨0x30c31a5728922c2b,0x35ba7d87a79401e7⟩
 | 4=>⟨0xca0adc878a8f1877,0xca7504823f715fee⟩
 | 5=>⟨-0x3c48b4424ecfaeccf,-0x35bbcc3581777e8a4⟩
 | _=>⟨0x7313ce9d1c83ea06,0x758cd17ac474203f⟩
theorem t8_verified : guard false (interval 9168 9171 net) t8=true:=by decide +kernel
theorem t8_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9168 9171) (bs g)) allowance=t8 g:=by interval_cases g <;>decide +kernel
theorem t8_radius : -129*s≤100*(frac 115 9168 9171).lo ∧ 100*(frac 115 9168 9171).hi≤129*s:=by decide +kernel
def t9 : Nat→ZBox
 | 0=>⟨0x37acdcffc4986c1c,0x3d1f11e62e2c1a5a⟩
 | 1=>⟨0xe787c954679da595,0xe82f0576222b675d⟩
 | 2=>⟨0x1a193177f71c0b,0x242d433a76f562⟩
 | 3=>⟨0x3071a3b882feffac,0x35692df20088d7fe⟩
 | 4=>⟨0xca03c5f7df36cf37,0xca6dbe9c22dbe20a⟩
 | 5=>⟨-0x3ca619e0ed07a617c,-0x3632363682c9d31ca⟩
 | _=>⟨0x734b188fd223f9b5,0x7595202a80d9a09c⟩
theorem t9_verified : guard false (interval 9171 9174 net) t9=true:=by decide +kernel
theorem t9_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9171 9174) (bs g)) allowance=t9 g:=by interval_cases g <;>decide +kernel
theorem t9_radius : -129*s≤100*(frac 115 9171 9174).lo ∧ 100*(frac 115 9171 9174).hi≤129*s:=by decide +kernel
def t10 : Nat→ZBox
 | 0=>⟨0x3753b902958a0c9f,0x3cc6288ff837403e⟩
 | 1=>⟨0xe79302391496eb68,0xe83a477817f7e7a4⟩
 | 2=>⟨0x1aee2b2ddcef63,0x2458834da97d4c⟩
 | 3=>⟨0x301fa5095f65fa0c,0x351767104fc7c93a⟩
 | 4=>⟨0xc9fcb1452aa8ade2,0xca667dfd323c3663⟩
 | 5=>⟨-0x3d029009c7752c1ed,-0x36a88167464bfc684⟩
 | _=>⟨0x73817e4e5c7d26a5,0x759b6dd11c911184⟩
theorem t10_verified : guard false (interval 9174 9177 net) t10=true:=by decide +kernel
theorem t10_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9174 9177) (bs g)) allowance=t10 g:=by interval_cases g <;>decide +kernel
theorem t10_radius : -129*s≤100*(frac 115 9174 9177).lo ∧ 100*(frac 115 9174 9177).hi≤129*s:=by decide +kernel
def t11 : Nat→ZBox
 | 0=>⟨0x36f8cfd506b70edc,0x3c6cc78fef7df8d5⟩
 | 1=>⟨0xe79e397f4cf487e1,0xe8459155005542e6⟩
 | 2=>⟨0x1bae5177a4201d,0x2472c6a33e9a8b⟩
 | 3=>⟨0x2fcc424cadf85847,0x34c546ac30c36581⟩
 | 4=>⟨0xc9f598a02ec05f53,0xca5f42a23a3de903⟩
 | 5=>⟨-0x3d623399ae0429c97,-0x371e62cedc467a79f⟩
 | _=>⟨0x73b68ed15166a7de,0x75a6d24fcc57c4da⟩
theorem t11_verified : guard false (interval 9177 9180 net) t11=true:=by decide +kernel
theorem t11_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9177 9180) (bs g)) allowance=t11 g:=by interval_cases g <;>decide +kernel
theorem t11_radius : -129*s≤100*(frac 115 9177 9180).lo ∧ 100*(frac 115 9177 9180).hi≤129*s:=by decide +kernel
def t12 : Nat→ZBox
 | 0=>⟨0x3699cd5cda868068,0x3c1329bbb797e2db⟩
 | 1=>⟨0xe7a968d1ea2ad2bc,0xe850ea9f40f06039⟩
 | 2=>⟨0x1c594d6e18db84,0x2480f26d935088⟩
 | 3=>⟨0x2f75aae17fa75fab,0x347301b257597e98⟩
 | 4=>⟨0xc9ee71aa7afc6eaf,0xca580c84bece4ca6⟩
 | 5=>⟨-0x3dce0eab9a8c59a29,-0x3793803175aa1a348⟩
 | _=>⟨0x73e9bf220d4e9602,0x75c6d2697842803e⟩
theorem t12_verified : guard false (interval 9180 9183 net) t12=true:=by decide +kernel
theorem t12_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9180 9183) (bs g)) allowance=t12 g:=by interval_cases g <;>decide +kernel
theorem t12_radius : -129*s≤100*(frac 115 9180 9183).lo ∧ 100*(frac 115 9180 9183).hi≤129*s:=by decide +kernel
def t13 : Nat→ZBox
 | 0=>⟨0x363a2f57f1f79005,0x3bb8e4728105f318⟩
 | 1=>⟨0xe7b49b8c9ae8bffc,0xe85c45d5b8edac76⟩
 | 2=>⟨0x1bde2f3e3eb0ba,0x2479aaf511b340⟩
 | 3=>⟨0x2f1e9a4a43fa83ad,0x3420387d7b660911⟩
 | 4=>⟨0xc9e74edcb69807e0,0xca50db6013db12e0⟩
 | 5=>⟨-0x3e385da9d3599ea8d,-0x3808231a65ce3580a⟩
 | _=>⟨0x741b99a4ee390138,0x75e3f3c14a9281e6⟩
theorem t13_verified : guard false (interval 9183 9186 net) t13=true:=by decide +kernel
theorem t13_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9183 9186) (bs g)) allowance=t13 g:=by interval_cases g <;>decide +kernel
theorem t13_radius : -129*s≤100*(frac 115 9183 9186).lo ∧ 100*(frac 115 9183 9186).hi≤129*s:=by decide +kernel
def t14 : Nat→ZBox
 | 0=>⟨0x35d9f8c52ab41545,0x3b5df96c00cf05ad⟩
 | 1=>⟨0xe7bfd177fb4b581d,0xe867a2a37b8ff28f⟩
 | 2=>⟨0x1b27872134cb50,0x245cf4fa5e7426⟩
 | 3=>⟨0x2ec7133f4f731f60,0x33ccecac91c6afe3⟩
 | 4=>⟨0xc9e03005b94d28a1,0xca49af1a4b2c9709⟩
 | 5=>⟨-0x3ea0e8a9defdba530,-0x387c1890ae47bcee4⟩
 | _=>⟨0x744bd651a4f49ea7,0x75fde61d4eb7da23⟩
theorem t14_verified : guard false (interval 9186 9189 net) t14=true:=by decide +kernel
theorem t14_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9186 9189) (bs g)) allowance=t14 g:=by interval_cases g <;>decide +kernel
theorem t14_radius : -129*s≤100*(frac 115 9186 9189).lo ∧ 100*(frac 115 9186 9189).hi≤129*s:=by decide +kernel
def t15 : Nat→ZBox
 | 0=>⟨0x35792cfbb678efa3,0x3b026ab27ba95161⟩
 | 1=>⟨0xe7cb0a554c15c26e,0xe87300aba7dd89dc⟩
 | 2=>⟨0x1a5c94581edce5,0x242ae2fcfde13d⟩
 | 3=>⟨0x2e6f18c4bfc68bfe,0x33792025b126b0de⟩
 | 4=>⟨0xc9d914ee085f5839,0xca428793b0fd9341⟩
 | 5=>⟨-0x3f07769c84bd46e3e,-0x38ef2c439bf40904f⟩
 | _=>⟨0x747a2ae1b746663b,0x7614575540dfd9d4⟩
theorem t15_verified : guard false (interval 9189 9192 net) t15=true:=by decide +kernel
theorem t15_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9189 9192) (bs g)) allowance=t15 g:=by interval_cases g <;>decide +kernel
theorem t15_radius : -129*s≤100*(frac 115 9189 9192).lo ∧ 100*(frac 115 9189 9192).hi≤129*s:=by decide +kernel
def t16 : Nat→ZBox
 | 0=>⟨0x3517cfacb037b79e,0x3aa63aa4a0a98325⟩
 | 1=>⟨0xe7d645de40cd8de2,0xe87e5f893da4d7af⟩
 | 2=>⟨0x197da9bda31cbc,0x23e395346da37f⟩
 | 3=>⟨0x2e16ae2bbd124446,0x3324d5179179fe84⟩
 | 4=>⟨0xc9d1fd57add1027b,0xca3b64a69de2c666⟩
 | 5=>⟨-0x3f6bcd60d80cdca21,-0x3961289b4257c3162⟩
 | _=>⟨0x74a64ae9e16b72be,0x7626f370cebc61e5⟩
theorem t16_verified : guard false (interval 9192 9195 net) t16=true:=by decide +kernel
theorem t16_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9192 9195) (bs g)) allowance=t16 g:=by interval_cases g <;>decide +kernel
theorem t16_radius : -129*s≤100*(frac 115 9192 9195).lo ∧ 100*(frac 115 9192 9195).hi≤129*s:=by decide +kernel
def t17 : Nat→ZBox
 | 0=>⟨0x34b5e4e49213153f,0x3a496bf74828d829⟩
 | 1=>⟨0xe7e183c4d091d4f6,0xe889becef5a24778⟩
 | 2=>⟨0x188b2788701cb3,0x238739805057e9⟩
 | 3=>⟨0x2dbdd7139f6a1612,0x32d00dfaf2a0a467⟩
 | 4=>⟨0xc9cae8fe120b1cbd,0xca3446274acd99cd⟩
 | 5=>⟨-0x3fcdb1d8395bb55c1,-0x39d1d6c9f379bf3b7⟩
 | _=>⟨0x74cfe7f55a404cf3,0x763564c7b22e0962⟩
theorem t17_verified : guard false (interval 9195 9198 net) t17=true:=by decide +kernel
theorem t17_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9195 9198) (bs g)) allowance=t17 g:=by interval_cases g <;>decide +kernel
theorem t17_radius : -129*s≤100*(frac 115 9195 9198).lo ∧ 100*(frac 115 9195 9198).hi≤129*s:=by decide +kernel
def t18 : Nat→ZBox
 | 0=>⟨0x3453710c8ac62a92,0x39ec01b715677865⟩
 | 1=>⟨0xe7ecc3b309dad57c,0xe8951e071cf462a8⟩
 | 2=>⟨0x17857b1c3f8533,0x23160b4faebb16⟩
 | 3=>⟨0x2d64976af79051ef,0x327acd93e8f710b2⟩
 | 4=>⟨0xc9c3d795d81d5f28,0xca2d2be3a750bf99⟩
 | 5=>⟨-0x402ce7fb472b96084,-0x3a40fedeb056b1592⟩
 | _=>⟨0x74f6b1a2f50d07a4,0x763f54239e7fa757⟩
theorem t18_verified : guard false (interval 9198 9201 net) t18=true:=by decide +kernel
theorem t18_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9198 9201) (bs g)) allowance=t18 g:=by interval_cases g <;>decide +kernel
theorem t18_radius : -129*s≤100*(frac 115 9198 9201).lo ∧ 100*(frac 115 9198 9201).hi≤129*s:=by decide +kernel
def t19 : Nat→ZBox
 | 0=>⟨0x33f078ebb1103838,0x398dff49f977802e⟩
 | 1=>⟨0xe7f8054ae94ef20d,0xe8a07cb37409dacb⟩
 | 2=>⟨0x166d1ed20cf1ca,0x2290537f57f46c⟩
 | 3=>⟨0x2d0af37079b040ea,0x322516f30e9eed9f⟩
 | 4=>⟨0xc9bcc8ccbcbcb5eb,0xca2615a3324d471b⟩
 | 5=>⟨-0x408932efb9e0e6d15,-0x3aae67d88d7758a85⟩
 | _=>⟨0x750dce3905cf30a9,0x764468e3f7a6d8e2⟩
theorem t19_verified : guard false (interval 9201 9204 net) t19=true:=by decide +kernel
theorem t19_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9201 9204) (bs g)) allowance=t19 g:=by interval_cases g <;>decide +kernel
theorem t19_radius : -129*s≤100*(frac 115 9201 9204).lo ∧ 100*(frac 115 9201 9204).hi≤129*s:=by decide +kernel
def t20 : Nat→ZBox
 | 0=>⟨0x338d01a813c73f34,0x392f6870960537f7⟩
 | 1=>⟨0xe803482633d951a8,0xe8abda4d11346349⟩
 | 2=>⟨0x154299b79b523e,0x21f6682f7062c1⟩
 | 3=>⟨0x2cb0efb3c8fc428b,0x31ceed769853fe8c⟩
 | 4=>⟨0xc9b5bc497824cdca,0xca1f0326d52e0fb9⟩
 | 5=>⟨-0x40e2551f24212be1e,-0x3b19d7bb069f2123e⟩
 | _=>⟨0x74dfafdebfe645e9,0x7644492349c0c503⟩
theorem t20_verified : guard false (interval 9204 9207 net) t20=true:=by decide +kernel
theorem t20_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9204 9207) (bs g)) allowance=t20 g:=by interval_cases g <;>decide +kernel
theorem t20_radius : -129*s≤100*(frac 115 9204 9207).lo ∧ 100*(frac 115 9204 9207).hi≤129*s:=by decide +kernel
def t21 : Nat→ZBox
 | 0=>⟨0x332910c7a53ee448,0x38d041477e99ecb3⟩
 | 1=>⟨0xe80e8bd6542d72d1,0xe8b73644470a2465⟩
 | 2=>⟨0x14067f4669045f,0x2148ac90441e13⟩
 | 3=>⟨0x2c569116231acec1,0x317854cb4ca8fd46⟩
 | 4=>⟨0xc9aeb1aba300c554,0xca17f428c1d6d515⟩
 | 5=>⟨-0x4138104e9101d70ec,-0x3b8313a33bf59feba⟩
 | _=>⟨0x74aa2562b3fa7a6d,0x763e99de75c5624e⟩
theorem t21_verified : guard false (interval 9207 9210 net) t21=true:=by decide +kernel
theorem t21_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9207 9210) (bs g)) allowance=t21 g:=by interval_cases g <;>decide +kernel
theorem t21_radius : -129*s≤100*(frac 115 9207 9210).lo ∧ 100*(frac 115 9207 9210).hi≤129*s:=by decide +kernel
def t22 : Nat→ZBox
 | 0=>⟨0x32c4ac3100bc3d7c,0x38708e485700b221⟩
 | 1=>⟨0xe819cfe43be209e7,0xe8c290008ebe5f07⟩
 | 2=>⟨0x12b96f12389e28,0x208790a6782bec⟩
 | 3=>⟨0x2bfbdccaea582f78,0x312150ed5c91bc3b⟩
 | 4=>⟨0xc9a7a88b9e7e1897,0xca10e85c536b4759⟩
 | 5=>⟨-0x418a25b6f8b5ff849,-0x3be9dfde127a085c3⟩
 | _=>⟨0x746ccf54aa5bf4d3,0x7632ff1d872e9e97⟩
theorem t22_verified : guard false (interval 9210 9213 net) t22=true:=by decide +kernel
theorem t22_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9210 9213) (bs g)) allowance=t22 g:=by interval_cases g <;>decide +kernel
theorem t22_radius : -129*s≤100*(frac 115 9210 9213).lo ∧ 100*(frac 115 9210 9213).hi≤129*s:=by decide +kernel
def t23 : Nat→ZBox
 | 0=>⟨0x325fda2c08bb7826,0x3810544acd7f1034⟩
 | 1=>⟨0xe82513d0484c66a1,0xe8cde6e076988815⟩
 | 2=>⟨0x115c146f5a11ed,0x1fb39106bb22f5⟩
 | 3=>⟨0x2ba0d8580d9e19b5,0x30c9e6291c29d7a6⟩
 | 4=>⟨0xc9a0a07a7fabd002,0xca09df6df211c1f1⟩
 | 5=>⟨-0x41d8561e83d745666,-0x3c4dffff30fd15938⟩
 | _=>⟨0x74274dfd67ce18b0,0x76211c1e2514c182⟩
theorem t23_verified : guard false (interval 9213 9216 net) t23=true:=by decide +kernel
theorem t23_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 115 9213 9216) (bs g)) allowance=t23 g:=by interval_cases g <;>decide +kernel
theorem t23_radius : -129*s≤100*(frac 115 9213 9216).lo ∧ 100*(frac 115 9213 9216).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B57
