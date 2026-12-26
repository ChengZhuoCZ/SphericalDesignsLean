import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B19
namespace SphericalDesigns.Mask.Sample.B19
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b190
 | 1=>b191
 | 2=>b192
 | 3=>b193
 | 4=>b194
 | 5=>b195
 | _=>b196
theorem fromOriginal (g:Nat)(hg:g<7):checked 39 g (bs g)=true:=by
 interval_cases g
 · exact b190_check
 · exact b191_check
 · exact b192_check
 · exact b193_check
 · exact b194_check
 · exact b195_check
 · exact b196_check
def t0 : Nat→ZBox
 | 0=>⟨0x1949a81e14af2722d,0x195c8eea8679e80b2⟩
 | 1=>⟨0x58fb638d4b8659d2,0x59ca47d3886bcff0⟩
 | 2=>⟨-0xf11b297ba1ae1e,-0xc760af37fccf96⟩
 | 3=>⟨0x42475ac404f0920e5,0x42ca8c739962149bd⟩
 | 4=>⟨0xea56ffc3aea5b91e,0xeb569ad93eb78881⟩
 | 5=>⟨-0x28a19d12ace8caf1e,-0x286a4d33efd29f43f⟩
 | _=>⟨0x1b91de8bb5a31eed1,0x1bdb76f9cc5b44c97⟩
theorem t0_verified : guard false (interval 3040 3050 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3040 3050) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 39 3040 3050).lo ∧ 100*(frac 39 3040 3050).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x193cb9fa545b9daa6,0x194f99938334c72ae⟩
 | 1=>⟨0x59894c972f3359e9,0x5a57284fe90cb6f3⟩
 | 2=>⟨-0xe89a150494c1d9,-0xc059539d42ff3f⟩
 | 3=>⟨0x41ee15b7e4423adcb,0x427083e62921280d0⟩
 | 4=>⟨0xeb06f58444f8cc6e,0xec019cfd1149fb47⟩
 | 5=>⟨-0x287b6a7932305e375,-0x28475017454d58cc4⟩
 | _=>⟨0x1b604c16954c157ff,0x1ba978a28d40b3869⟩
theorem t1_verified : guard false (interval 3050 3060 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3050 3060) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 39 3050 3060).lo ∧ 100*(frac 39 3050 3060).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x192fd6ba04185ebe5,0x1942b0189d274ac2d⟩
 | 1=>⟨0x5a163752df7498b0,0x5ae30bedfaa9f772⟩
 | 2=>⟨-0xdcda488bf02c18,-0xb5d4b38a5d7b8f⟩
 | 3=>⟨0x419581f78b14c589d,0x421730f21c7a5b7dd⟩
 | 4=>⟨0xebb329d42ed7037e,0xeca8effee9665e09⟩
 | 5=>⟨-0x28576c96953a1b1de,-0x28263f216c5b13b3a⟩
 | _=>⟨0x1b2f2822a397ca1a4,0x1b780b9bbe7c6b744⟩
theorem t2_verified : guard false (interval 3060 3070 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3060 3070) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 39 3060 3070).lo ∧ 100*(frac 39 3060 3070).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x1922fdc5a98109415,0x1935d1cc2cd3c6db8⟩
 | 1=>⟨0x5aa2263e2cf394dd,0x5b6df45e0de248ce⟩
 | 2=>⟨-0xce1dc374f93658,-0xa817abfcfd3874⟩
 | 3=>⟨0x413d9c3d615d8fc74,0x41be900f679a01764⟩
 | 4=>⟨0xec5bad640f6e2a2c,0xed4ca0c553373582⟩
 | 5=>⟨-0x28357b10d98e949e3,-0x2806f054b9252d76f⟩
 | _=>⟨0x1afe468e0f9a0717a,0x1b46ff2cbb361a896⟩
theorem t3_verified : guard false (interval 3070 3080 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3070 3080) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 39 3070 3080).lo ∧ 100*(frac 39 3070 3080).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x19162e940ce9f4a6b,0x1928fe0dff4bb0f1f⟩
 | 1=>⟨0x5b2d1aea925a47a8,0x5bf7e27f3dcde05a⟩
 | 2=>⟨-0xbcb1b7455bd205,-0x9771b53e5168c1⟩
 | 3=>⟨0x40e661744c4956546,0x41669de3d7491d67e⟩
 | 4=>⟨0xed008e3169ded18d,0xedecba04e1171b0c⟩
 | 5=>⟨-0x28156946408482ad5,-0x27e93598dd3d96855⟩
 | _=>⟨0x1acd81174d2ef06e3,0x1b162870867547d1b⟩
theorem t4_verified : guard false (interval 3080 3090 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3080 3090) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 39 3080 3090).lo ∧ 100*(frac 39 3080 3090).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x190968ab64165405e,0x191c344c9bb80b890⟩
 | 1=>⟨0x5bb7161b794750a4,0x5c80d67e264608e4⟩
 | 2=>⟨-0xa8ecfd768584d7,-0x843b68a5ac8fca⟩
 | 3=>⟨0x408fceb9c3957b886,0x410f5745c16243ed9⟩
 | 4=>⟨0xeda1d7df67c7db0d,0xee89449909f806e6⟩
 | 5=>⟨-0x27f7070fb61521242,-0x27ccdd80ad12d0241⟩
 | _=>⟨0x1a9cb78aea447f8cf,0x1ae5628d1494a68c6⟩
theorem t5_verified : guard false (interval 3090 3100 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3090 3100) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 39 3090 3100).lo ∧ 100*(frac 39 3090 3100).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x18fcaba23cd106f2a,0x190f74064a04f613d⟩
 | 1=>⟨0x5c4017e567ee6aa1,0x5d08cff4416431bd⟩
 | 2=>⟨-0x932e750b759441,-0x6ed4e1c6a1572c⟩
 | 3=>⟨0x4039e15f36404d0d8,0x40b8b93e076369fe8⟩
 | 4=>⟨0xee3f94107dd01e9f,0xef2247dcc01ed0db⟩
 | 5=>⟨-0x27da2187d2d03acf2,-0x27b1b413e0aaab889⟩
 | _=>⟨0x1a6bcfda5aa16a586,0x1ab48ed3c219efcec⟩
theorem t6_verified : guard false (interval 3100 3110 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3100 3110) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 39 3100 3110).lo ∧ 100*(frac 39 3100 3110).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x18eff5a3f26226ffb,0x1902bcc9d9db291de⟩
 | 1=>⟨0x5cc81fcc4ceedca4,0x5d8ffab270e82b47⟩
 | 2=>⟨-0x7be33efff63a60,-0x576c03b844d040⟩
 | 3=>⟨0x3fe47a529a7c0826f,0x4062c1096bc930583⟩
 | 4=>⟨0xeed9cabfbfb07d2a,0xefb867f663b364fc⟩
 | 5=>⟨-0x27be83d7bd51d9d43,-0x27975bc18c6349089⟩
 | _=>⟨0x1a3aaa2fe196fbde7,0x1a8395aa7862f92bf⟩
theorem t7_verified : guard false (interval 3110 3120 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3110 3120) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 39 3110 3120).lo ∧ 100*(frac 39 3110 3120).hi≤129*s:=by decide +kernel
def t8 : Nat→ZBox
 | 0=>⟨0x18e3435002b55b61c,0x18f60e372791ec7b5⟩
 | 1=>⟨0x5d4f2ce99bbb43db,0x5e16b78761a71240⟩
 | 2=>⟨-0x636551f0e0ddac,-0x3e1116f9d1ea3d⟩
 | 3=>⟨0x3f8f59ef350ced7d9,0x400d6c193ce7ac42c⟩
 | 4=>⟨0xef708298c4f53681,0xf04d0199014665cd⟩
 | 5=>⟨-0x27a3f7ecc0e255668,-0x277d67fdf1fe12261⟩
 | _=>⟨0x1a091b72bbf528963,0x1a5262ea945d14c6c⟩
theorem t8_verified : guard false (interval 3120 3130 net) t8=true:=by decide +kernel
theorem t8_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3120 3130) (bs g)) allowance=t8 g:=by interval_cases g <;>decide +kernel
theorem t8_radius : -129*s≤100*(frac 39 3120 3130).lo ∧ 100*(frac 39 3120 3130).hi≤129*s:=by decide +kernel
def t9 : Nat→ZBox
 | 0=>⟨0x18d69918cefce2037,0x18e96ca23a5460bd1⟩
 | 1=>⟨0x5dd4af7a7a3b4edb,0x5e9c77c9fddcca8a⟩
 | 2=>⟨-0x4a8c1b682a0c59,-0x23f6febc4bcc9b⟩
 | 3=>⟨0x3f3ad8b93839852ee,0x3fb912322de753d3c⟩
 | 4=>⟨0xf001cd2ec6d774f1,0xf0de24753d5f5939⟩
 | 5=>⟨-0x278ab3faaf9e58b5f,-0x27641e44536da4fd0⟩
 | _=>⟨0x19d73fa420a3f3e06,0x1a211178e055ddd55⟩
theorem t9_verified : guard false (interval 3130 3140 net) t9=true:=by decide +kernel
theorem t9_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3130 3140) (bs g)) allowance=t9 g:=by interval_cases g <;>decide +kernel
theorem t9_radius : -129*s≤100*(frac 39 3130 3140).lo ∧ 100*(frac 39 3130 3140).hi≤129*s:=by decide +kernel
def t10 : Nat→ZBox
 | 0=>⟨0x18c9f6c3c2b7a532a,0x18dcd499b118da16f⟩
 | 1=>⟨0x5e5905d635d984c7,0x5f213a48b9ec4199⟩
 | 2=>⟨-0x315d8451b449a8,-0x98abd2cdf241c⟩
 | 3=>⟨0x3ee6f45a1f746227d,0x3f657358a18981238⟩
 | 4=>⟨0xf08f041115e348d3,0xf16bd61818a38863⟩
 | 5=>⟨-0x277220e2c2237c8c5,-0x274b4014acbdfe61f⟩
 | _=>⟨0x19a5146d3d7cae85f,0x19ef866b632687191⟩
theorem t10_verified : guard false (interval 3140 3150 net) t10=true:=by decide +kernel
theorem t10_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3140 3150) (bs g)) allowance=t10 g:=by interval_cases g <;>decide +kernel
theorem t10_radius : -129*s≤100*(frac 39 3140 3150).lo ∧ 100*(frac 39 3140 3150).hi≤129*s:=by decide +kernel
def t11 : Nat→ZBox
 | 0=>⟨0x18bd5c35fa74ec6de,0x18d044821c81a5d51⟩
 | 1=>⟨0x5edc5b983d073078,0x5fa4fd758630ea29⟩
 | 2=>⟨-0x1815bcb2522fda,0x10c7b290ba8636⟩
 | 3=>⟨0x3e93ab2a7c0ad0301,0x3f1271025b79cf7de⟩
 | 4=>⟨0xf118cacd01a28c68,0xf1f61ad340b22a86⟩
 | 5=>⟨-0x2759e43e54ddb19de,-0x27329c28f9ef52145⟩
 | _=>⟨0x19729ccbcb1929a26,0x19bdb47380eb6abdf⟩
theorem t11_verified : guard false (interval 3150 3160 net) t11=true:=by decide +kernel
theorem t11_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3150 3160) (bs g)) allowance=t11 g:=by interval_cases g <;>decide +kernel
theorem t11_radius : -129*s≤100*(frac 39 3150 3160).lo ∧ 100*(frac 39 3150 3160).hi≤129*s:=by decide +kernel
def t12 : Nat→ZBox
 | 0=>⟨0x18b0c9601fd76b5a0,0x18c3bc4cecf8ed8e2⟩
 | 1=>⟨0x5f5eaf4b9c885aaf,0x6027bfec1c666f98⟩
 | 2=>⟨0xe0d8da991672,0x2a9821675ed997⟩
 | 3=>⟨0x3e40fb885f92cc519,0x3ec009915ba65e0eb⟩
 | 4=>⟨0xf19f25f71a478fdb,0xf27cf7881235bfe3⟩
 | 5=>⟨-0x2741cb592437646a0,-0x2719fef09b9c59874⟩
 | _=>⟨0x193fe0ae2b55bf366,0x198ba00a7b04a102c⟩
theorem t12_verified : guard false (interval 3160 3170 net) t12=true:=by decide +kernel
theorem t12_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3160 3170) (bs g)) allowance=t12 g:=by interval_cases g <;>decide +kernel
theorem t12_radius : -129*s≤100*(frac 39 3160 3170).lo ∧ 100*(frac 39 3160 3170).hi≤129*s:=by decide +kernel
def t13 : Nat→ZBox
 | 0=>⟨0x18a43e429e4334f53,0x18b73bfbc19705c71⟩
 | 1=>⟨0x5fdfffaa468380b4,0x60a9807195de2a57⟩
 | 2=>⟨0x191fb08dda1c28,0x43849ea63a3136⟩
 | 3=>⟨0x3deee3feaec44241d,0x3e6e3b95c392934be⟩
 | 4=>⟨0xf2221a7763a71c96,0xf3007184fad38dc8⟩
 | 5=>⟨-0x2729a61f99a8562a5,-0x2701373d039288414⟩
 | _=>⟨0x190cec83b386dbb83,0x1959528fd7b399860⟩
theorem t13_verified : guard false (interval 3170 3180 net) t13=true:=by decide +kernel
theorem t13_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3170 3180) (bs g)) allowance=t13 g:=by interval_cases g <;>decide +kernel
theorem t13_radius : -129*s≤100*(frac 39 3170 3180).lo ∧ 100*(frac 39 3170 3180).hi≤129*s:=by decide +kernel
def t14 : Nat→ZBox
 | 0=>⟨0x1897baecae1ae3339,0x18aac39f91b1713e9⟩
 | 1=>⟨0x60604bb3594d9ce5,0x612a3e0c0e6d8c03⟩
 | 2=>⟨0x30416670da5638,0x5b2fc7bc9f5cd2⟩
 | 3=>⟨0x3d9d6342055494d65,0x3e1d05cb035c4aefa⟩
 | 4=>⟨0xf2a1adc1077b565c,0xf3808ebe2d4ff0a8⟩
 | 5=>⟨-0x271147b5f3b9b6c00,-0x26e816d63da7dc462⟩
 | _=>⟨0x18d9d0c0af1aab490,0x1926d9e7649fc09c6⟩
theorem t14_verified : guard false (interval 3180 3190 net) t14=true:=by decide +kernel
theorem t14_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3180 3190) (bs g)) allowance=t14 g:=by interval_cases g <;>decide +kernel
theorem t14_radius : -129*s≤100*(frac 39 3180 3190).lo ∧ 100*(frac 39 3180 3190).hi≤129*s:=by decide +kernel
def t15 : Nat→ZBox
 | 0=>⟨0x188b3f7b32643b641,0x189e5357a8d8ac738⟩
 | 1=>⟨0x60df92bedd4a6d57,0x61a9f817f23153b4⟩
 | 2=>⟨0x456ea3dcec93b9,0x714482aa03c908⟩
 | 3=>⟨0x3d4c782d364a386a6,0x3dcc6714a28cb2493⟩
 | 4=>⟨0xf31de602c6fe97ee,0xf3fd55ff49b7e0b0⟩
 | 5=>⟨-0x26f88700a4b823ea6,-0x26ce73002017682e9⟩
 | _=>⟨0x18a6a15875368b8a7,0x18f456193b68d401a⟩
theorem t15_verified : guard false (interval 3190 3200 net) t15=true:=by decide +kernel
theorem t15_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 39 3190 3200) (bs g)) allowance=t15 g:=by interval_cases g <;>decide +kernel
theorem t15_radius : -129*s≤100*(frac 39 3190 3200).lo ∧ 100*(frac 39 3190 3200).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B19
