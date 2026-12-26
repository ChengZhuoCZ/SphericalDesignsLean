import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B56
namespace SphericalDesigns.Mask.Sample.B56
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b560
 | 1=>b561
 | 2=>b562
 | 3=>b563
 | 4=>b564
 | 5=>b565
 | _=>b566
theorem fromOriginal (g:Nat)(hg:g<7):checked 113 g (bs g)=true:=by
 interval_cases g
 · exact b560_check
 · exact b561_check
 · exact b562_check
 · exact b563_check
 · exact b564_check
 · exact b565_check
 · exact b566_check
def t0 : Nat→ZBox
 | 0=>⟨0x4af7626404a252d2,0x505068411c5a5bfa⟩
 | 1=>⟨0xe47e71a8fa56b0fc,0xe55f15586883247a⟩
 | 2=>⟨-0x2d60be5a2d31e4,-0xea9585577fb72⟩
 | 3=>⟨0x42a9303f9667f6d1,0x47cf883b85bc9681⟩
 | 4=>⟨0xcbe2e67c5ad21645,0xcc790d1e62b824b7⟩
 | 5=>⟨-0x2b9c110aa4af1f1fe,-0x284acc6cc44a534a6⟩
 | _=>⟨0x7402bb3deac26267,0x76fffbded58d2d1c⟩
theorem t0_verified : guard false (interval 8960 8980 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 113 8960 8980) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 113 8960 8980).lo ∧ 100*(frac 113 8960 8980).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x49481b3a1930d313,0x4e9bdf2699e4fc2d⟩
 | 1=>⟨0xe4c9dc49d6526f0e,0xe5a983bcb69948d4⟩
 | 2=>⟨-0x2e7195b2d4dd66,-0x16f32f720ed728⟩
 | 3=>⟨0x4101bd31894b81f4,0x4623deb5d6bd1ba4⟩
 | 4=>⟨0xcbb121953aa03f8f,0xcc4769e76b2949a4⟩
 | 5=>⟨-0x2be1e2faeae9c7192,-0x28d4f9311542d9f92⟩
 | _=>⟨0x737cf087f696d207,0x762eefc0f96d3369⟩
theorem t1_verified : guard false (interval 8980 9000 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 113 8980 9000) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 113 8980 9000).lo ∧ 100*(frac 113 8980 9000).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x4792ae0028bdff23,0x4ce47076998aae2d⟩
 | 1=>⟨0xe514ca6f68ba5434,0xe5f394ad693d3ce8⟩
 | 2=>⟨-0x2c702f4980094d,-0x16857f0fdc98bd⟩
 | 3=>⟨0x3f56bd3c64a66d9e,0x44777fd42f0e8858⟩
 | 4=>⟨0xcb7f226fa76328c1,0xcc15a9447549f3f2⟩
 | 5=>⟨-0x2c4f8559aedb4d8e0,-0x296ac1627648877c4⟩
 | _=>⟨0x72f0cead04fd9d91,0x754c980d2f876659⟩
theorem t2_verified : guard false (interval 9000 9020 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 113 9000 9020) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 113 9000 9020).lo ∧ 100*(frac 113 9000 9020).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x45c5685dec701661,0x4b2bb9f86d242254⟩
 | 1=>⟨0xe55f31a4e7b7641e,0xe63de4cecba34958⟩
 | 2=>⟨-0x283f64085409c6,-0xda487b747cec1⟩
 | 3=>⟨0x3d9b7c952ef90fd3,0x42cbcedcf7dcaa0b⟩
 | 4=>⟨0xcb4cae1971ff6044,0xcbe3e16d2dc9cdfa⟩
 | 5=>⟨-0x2d703f3e0c876b195,-0x2a0f12a4243da1a64⟩
 | _=>⟨0x72344cc75b6a32a1,0x74693d1882dfc73f⟩
theorem t3_verified : guard false (interval 9020 9040 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 113 9020 9040) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 113 9020 9040).lo ∧ 100*(frac 113 9020 9040).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x43eabcb8f06c6fa0,0x496945c29173f208⟩
 | 1=>⟨0xe5a9145c67a02e91,0xe687bfb5906dbab3⟩
 | 2=>⟨-0x20b9bda0ba06c3,-0x238f1aa5c8753⟩
 | 3=>⟨0x3bd66366abd6f744,0x41196d8c41c8bc42⟩
 | 4=>⟨0xcb1a23ada0a5bb5d,0xcbb1ea82a53a8ee6⟩
 | 5=>⟨-0x2eedc08844b00f0b6,-0x2afe993ddf1bcfde0⟩
 | _=>⟨0x71a49a64b5ef9a77,0x7397e04fe9aa1a7b⟩
theorem t4_verified : guard false (interval 9040 9060 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 113 9040 9060) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 113 9040 9060).lo ∧ 100*(frac 113 9040 9060).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x42f73273309114ab,0x479875cfa9647ea5⟩
 | 1=>⟨0xe5f2ac6bd410497e,0xe6ac4f36c9027da8⟩
 | 2=>⟨-0x16a5db5f716694,0x39c53edf1900d⟩
 | 3=>⟨0x3aef20ba86d609f9,0x3f5c44876065e2fe⟩
 | 4=>⟨0xcb00f29ef32684d5,0xcb7fc100cabea056⟩
 | 5=>⟨-0x2fd18624b7021300a,-0x2c4b2df486fcf7bf8⟩
 | _=>⟨0x719e18519af249eb,0x72f2829a45a837a0⟩
theorem t5_verified : guard false (interval 9060 9070 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 113 9060 9070) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 113 9060 9070).lo ∧ 100*(frac 113 9060 9070).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x41fec9be3526f156,0x46b531ac087eb643⟩
 | 1=>⟨0xe6170edeeb481891,0xe6d11e1e3221d05a⟩
 | 2=>⟨-0x12ce10f0b92214,0xa14274bb2b7c5⟩
 | 3=>⟨0x3a041854d4bef119,0x3e818c90c5a3e4d6⟩
 | 4=>⟨0xcae7bb38154945de,0xcb66d51dbdfbdb62⟩
 | 5=>⟨-0x30d1a53a2dce4d083,-0x2cd05c24c5a51768d⟩
 | _=>⟨0x717e50f5b86e3943,0x72e13a79d3df8122⟩
theorem t6_verified : guard false (interval 9070 9080 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 113 9070 9080) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 113 9070 9080).lo ∧ 100*(frac 113 9070 9080).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x4100fcd55c269ff1,0x45cf4b91984971d4⟩
 | 1=>⟨0xe63b653cb512ee63,0xe6f5f0f43af74c4c⟩
 | 2=>⟨-0xebbde6fc6148d,0x10abd7a5cb8db6⟩
 | 3=>⟨0x3914d7d2cd0661bd,0x3da4f510271af212⟩
 | 4=>⟨0xcace8feb7c851b8a,0xcb4dfaca0cbc1603⟩
 | 5=>⟨-0x31ed6c3d03d4535a3,-0x2d67f78aa9ec6f5c8⟩
 | _=>⟨0x716f164971b283fb,0x72e791fc5800846f⟩
theorem t7_verified : guard false (interval 9080 9090 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 113 9080 9090) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 113 9080 9090).lo ∧ 100*(frac 113 9080 9090).hi≤129*s:=by decide +kernel
def t8 : Nat→ZBox
 | 0=>⟨0x3ffd41ed3ddffb41,0x44e62b965ca41f6f⟩
 | 1=>⟨0xe65fb62e4f322a11,0xe71acee471c2c141⟩
 | 2=>⟨-0xa8d1cab791434,0x173fbb9ec2ed45⟩
 | 3=>⟨0x3820e9ae8f5320c4,0x3cc60125068c5e37⟩
 | 4=>⟨0xcab576139c79f194,0xcb35384572f639e7⟩
 | 5=>⟨-0x3324afc1cc4217d27,-0x2e141c923af7a0d23⟩
 | _=>⟨0x7171836b0e94c8bf,0x732a3fcd9e334201⟩
theorem t8_verified : guard false (interval 9090 9100 net) t8=true:=by decide +kernel
theorem t8_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 113 9090 9100) (bs g)) allowance=t8 g:=by interval_cases g <;>decide +kernel
theorem t8_radius : -129*s≤100*(frac 113 9090 9100).lo ∧ 100*(frac 113 9090 9100).hi≤129*s:=by decide +kernel
def t9 : Nat→ZBox
 | 0=>⟨0x3ef312d4ebdfeeb1,0x43f9667b7b626042⟩
 | 1=>⟨0xe68407573eafbce3,0xe73fbfcd1225fc8a⟩
 | 2=>⟨-0x66a2161556e7b,0x1dad276c8e0423⟩
 | 3=>⟨0x3727dc0ce3c1d3ac,0x3be45463f522fb27⟩
 | 4=>⟨0xca9c700562ae1b16,0xcb1c946607904479⟩
 | 5=>⟨-0x34769dd1075296b7d,-0x2ed4fff7588b7c8a6⟩
 | _=>⟨0x71857c22a02e93d5,0x739faedc667c0210⟩
theorem t9_verified : guard false (interval 9100 9110 net) t9=true:=by decide +kernel
theorem t9_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 113 9100 9110) (bs g)) allowance=t9 g:=by interval_cases g <;>decide +kernel
theorem t9_radius : -129*s≤100*(frac 113 9100 9110).lo ∧ 100*(frac 113 9100 9110).hi≤129*s:=by decide +kernel
def t10 : Nat→ZBox
 | 0=>⟨0x3de1f0a9787b1f9a,0x430890b4e4e041ba⟩
 | 1=>⟨0xe6a85e51553b3645,0xe764cb7ed92e5cc1⟩
 | 2=>⟨-0x27b701be562c9,0x23d30217ee75f2⟩
 | 3=>⟨0x362943f6ee44bcc8,0x3aff9290e3856865⟩
 | 4=>⟨0xca8363ae96580163,0xcb0415ee51d28709⟩
 | 5=>⟨-0x35e1adcf427f8ba6b,-0x2faa25b3175b05507⟩
 | _=>⟨0x71a9d64646d84c4a,0x742e969f91e0f810⟩
theorem t10_verified : guard false (interval 9110 9120 net) t10=true:=by decide +kernel
theorem t10_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 113 9110 9120) (bs g)) allowance=t10 g:=by interval_cases g <;>decide +kernel
theorem t10_radius : -129*s≤100*(frac 113 9110 9120).lo ∧ 100*(frac 113 9110 9120).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B56
