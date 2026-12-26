import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B16
namespace SphericalDesigns.Mask.Sample.B16
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b160
 | 1=>b161
 | 2=>b162
 | 3=>b163
 | 4=>b164
 | 5=>b165
 | _=>b166
theorem fromOriginal (g:Nat)(hg:g<7):checked 33 g (bs g)=true:=by
 interval_cases g
 · exact b160_check
 · exact b161_check
 · exact b162_check
 · exact b163_check
 · exact b164_check
 · exact b165_check
 · exact b166_check
def t0 : Nat→ZBox
 | 0=>⟨0x1bdb4305605c4deea,0x1c10b1231d0605c3c⟩
 | 1=>⟨0x35a0daa0b5e20290,0x3904780c407c1ca5⟩
 | 2=>⟨-0x1a22869c72790e3,-0xab91f4c1531204⟩
 | 3=>⟨0x55ee4db672e87cd44,0x57bf0ead2093b545f⟩
 | 4=>⟨0xa7b780dfe280e1a2,0xafdc967b211cec8b⟩
 | 5=>⟨-0x2de8305f37815f7f4,-0x2c8343dba3273ff7f⟩
 | _=>⟨0x2e904a71381d74ebb,0x306abf8c5e3eb5d9a⟩
theorem t0_verified : guard true (interval 2560 2592 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2560 2592) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 33 2560 2592).lo ∧ 100*(frac 33 2560 2592).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x1bd01bf8232c28b0a,0x1be135999196dde17⟩
 | 1=>⟨0x38b1404482b28456,0x39c24682558f12da⟩
 | 2=>⟨-0x1891ce133d227f2,-0x1533bad597deb15⟩
 | 3=>⟨0x55868ac927289d858,0x5619eb750e952cfde⟩
 | 4=>⟨0xaf1757e657c8ea08,0xb19acd2bd8ba8126⟩
 | 5=>⟨-0x2e291fdc752332fbb,-0x2dcb2a444a1c28526⟩
 | _=>⟨0x2e900c546cf24cca4,0x2f24af734bafb18a4⟩
theorem t1_verified : guard false (interval 2592 2600 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2592 2600) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 33 2592 2600).lo ∧ 100*(frac 33 2592 2600).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x1bc44bd80f68b6ec5,0x1bd569fbb3d795069⟩
 | 1=>⟨0x3971662d9480a0bd,0x3a80c3e8e6b0aef1⟩
 | 2=>⟨-0x18c28d5f3d0c155,-0x15923b2374ff0c1⟩
 | 3=>⟨0x551effd73ba64197d,0x55b1f41c4bb861108⟩
 | 4=>⟨0xb0dcf1f5714bd875,0xb35752a5cc1cc777⟩
 | 5=>⟨-0x2e649cbe35719f311,-0x2e0e8e62a218a26b2⟩
 | _=>⟨0x2e47350c01be15e71,0x2edae930b3e793dce⟩
theorem t2_verified : guard false (interval 2600 2608 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2600 2608) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 33 2600 2608).lo ∧ 100*(frac 33 2600 2608).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x1bb86bd7c98c66186,0x1bc98f34e569f71c0⟩
 | 1=>⟨0x3a3056e19e1bb10c,0x3b3e01a49cbd2790⟩
 | 2=>⟨-0x185cff6098b8ada,-0x154fe8217afee37⟩
 | 3=>⟨0x54b7e9009536a433b,0x554a6f0578b08ee49⟩
 | 4=>⟨0xb29c16371ad73563,0xb50d4764ca7560f9⟩
 | 5=>⟨-0x2e9a7de38fbe54876,-0x2e4c4c89030aaf670⟩
 | _=>⟨0x2df769d7ece046b3e,0x2e8a6cd7f45e43e1d⟩
theorem t3_verified : guard false (interval 2608 2616 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2608 2616) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 33 2608 2616).lo ∧ 100*(frac 33 2608 2616).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x1bac7d67d95bbaf03,0x1bbda6b426b543be7⟩
 | 1=>⟨0x3aedf7721d1f8b5d,0x3bf9e4b1c440f83a⟩
 | 2=>⟨-0x1774c17c4d3a2c2,-0x1480e76c2dbc9ef⟩
 | 3=>⟨0x5451499c44cd02933,0x54e35f832d5413a2b⟩
 | 4=>⟨0xb45481b3c32db22f,0xb6bc682708603080⟩
 | 5=>⟨-0x2ecacc74f1a4348ad,-0x2e846d32f4a73a60b⟩
 | _=>⟨0x2da12921101228fd0,0x2e33b82c1f0e7c2b8⟩
theorem t4_verified : guard false (interval 2616 2624 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2616 2624) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 33 2616 2624).lo ∧ 100*(frac 33 2616 2624).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x1ba081f66398ba24e,0x1bb1b1e607f77a6b3⟩
 | 1=>⟨0x3baa2ef3e55c277d,0x3cb454142764dfe0⟩
 | 2=>⟨-0x161cbf9ee66bc4c,-0x1338b1e4bce06bb⟩
 | 3=>⟨0x53eb24ef6be001a67,0x547cc8d6811fda97b⟩
 | 4=>⟨0xb605f86cf70b058f,0xb86478ad0e2f088e⟩
 | 5=>⟨-0x2ef59313255f22505,-0x2eb6fa04576dc2d2f⟩
 | _=>⟨0x2d44f2318cadc8644,0x2dd74a69de2cad827⟩
theorem t5_verified : guard false (interval 2624 2632 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2624 2632) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 33 2624 2632).lo ∧ 100*(frac 33 2624 2632).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x1b947972b9a205adc,0x1ba5b24a5a342804d⟩
 | 1=>⟨0x3c64e67dcc03c5b7,0x3d6d791c6cf00993⟩
 | 2=>⟨-0x14682e7f809c035,-0x117df331ee4ecf3⟩
 | 3=>⟨0x53856a55efd6b050d,0x5416ae2e8f90e4181⟩
 | 4=>⟨0xb7b045324aa79bb1,0xba0668bb43b88a73⟩
 | 5=>⟨-0x2f1bb391aeb338646,-0x2ee3fe2083a97ee0f⟩
 | _=>⟨0x2ce289cc40271562b,0x2d75ac3db582cc5ee⟩
theorem t6_verified : guard false (interval 2632 2640 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2632 2640) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 33 2632 2640).lo ∧ 100*(frac 33 2632 2640).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x1b8861b0b086e2e1d,0x1b99a91b68121868b⟩
 | 1=>⟨0x3d1e095be134823c,0x3e25eb4d8865c317⟩
 | 2=>⟨-0x1266416a8a93659,-0xf472df4cfa6816⟩
 | 3=>⟨0x531fe7b4a08cfe9de,0x53b112a5636ae3ef2⟩
 | 4=>⟨0xb9533a2bf09cfe0b,0xbba51c3154ce4df9⟩
 | 5=>⟨-0x2f3f6fd0c73a73ba4,-0x2f0b867ab892cc156⟩
 | _=>⟨0x2c789ec19374b9de8,0x2d0f4ec1ce7014fde⟩
theorem t7_verified : guard false (interval 2640 2648 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2640 2648) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 33 2640 2648).lo ∧ 100*(frac 33 2640 2648).hi≤129*s:=by decide +kernel
def t8 : Nat→ZBox
 | 0=>⟨0x1b7c41c7b0fe8420f,0x1b8d9c4a490d6b34f⟩
 | 1=>⟨0x3dd4914332e153a3,0x3edcb41938b4791a⟩
 | 2=>⟨-0x104924c6e56ebd0,-0xcd461ff11e48f2⟩
 | 3=>⟨0x52bae78c02318ed76,0x534c4346efea032a8⟩
 | 4=>⟨0xbaea6c5e8dda32ea,0xbd3c498fc173482f⟩
 | 5=>⟨-0x2f5dcab30625eaef0,-0x2f2a98a73e39af7dc⟩
 | _=>⟨0x2c0a79c0c10755aee,0x2ca7102873e04bb4b⟩
theorem t8_verified : guard false (interval 2648 2656 net) t8=true:=by decide +kernel
theorem t8_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2648 2656) (bs g)) allowance=t8 g:=by interval_cases g <;>decide +kernel
theorem t8_radius : -129*s≤100*(frac 33 2648 2656).lo ∧ 100*(frac 33 2648 2656).hi≤129*s:=by decide +kernel
def t9 : Nat→ZBox
 | 0=>⟨0x1b701b154c664927c,0x1b818985450ab50e6⟩
 | 1=>⟨0x3e8914eaaf4ec28d,0x3f91c5282b14b22b⟩
 | 2=>⟨-0xe03e50664611bb,-0xa34f93273281d7⟩
 | 3=>⟨0x52566c6ab4e9a2fb2,0x52e80ef91410dd1c2⟩
 | 4=>⟨0xbc78bc761724943f,0xbecbd502fa8d083c⟩
 | 5=>⟨-0x2f76d99c50deedb23,-0x2f437cf39196b7bca⟩
 | _=>⟨0x2b989a61a47776543,0x2c3b95d9c230b3a82⟩
theorem t9_verified : guard false (interval 2656 2664 net) t9=true:=by decide +kernel
theorem t9_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2656 2664) (bs g)) allowance=t9 g:=by interval_cases g <;>decide +kernel
theorem t9_radius : -129*s≤100*(frac 33 2656 2664).lo ∧ 100*(frac 33 2656 2664).hi≤129*s:=by decide +kernel
def t10 : Nat→ZBox
 | 0=>⟨0x1b63eef20ec90de8b,0x1b7570bf3951cf016⟩
 | 1=>⟨0x3f3bc78a000d99d7,0x40450ea58c8f2b92⟩
 | 2=>⟨-0xb9a9592de3f86c,-0x7776df91c8a34f⟩
 | 3=>⟨0x51f27958ef1288430,0x528464676d55a06b5⟩
 | 4=>⟨0xbdff39d8011bedc4,0xc053a1d145efb124⟩
 | 5=>⟨-0x2f8ab17ba30f5145a,-0x2f571db90382baf4c⟩
 | _=>⟨0x2b237eada839244cb,0x2bcca9d9dbeb5b602⟩
theorem t10_verified : guard false (interval 2664 2672 net) t10=true:=by decide +kernel
theorem t10_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2664 2672) (bs g)) allowance=t10 g:=by interval_cases g <;>decide +kernel
theorem t10_radius : -129*s≤100*(frac 33 2664 2672).lo ∧ 100*(frac 33 2664 2672).hi≤129*s:=by decide +kernel
def t11 : Nat→ZBox
 | 0=>⟨0x1b57beb065a763f7d,0x1b69534e6f26d2177⟩
 | 1=>⟨0x3fec9c69a5aa235f,0x40f683ed996e1f04⟩
 | 2=>⟨-0x91b60d30e8f34d,-0x4a92c67ada32ef⟩
 | 3=>⟨0x518f111453bcffa0d,0x522146533f806e88f⟩
 | 4=>⟨0xbf7dd059d0514c5e,0xc1d39c15671a5228⟩
 | 5=>⟨-0x2f996b2115691f17c,-0x2f659189cc87a7c41⟩
 | _=>⟨0x2aaba2850111f0e80,0x2b5ac993bf8176297⟩
theorem t11_verified : guard false (interval 2672 2680 net) t11=true:=by decide +kernel
theorem t11_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2672 2680) (bs g)) allowance=t11 g:=by interval_cases g <;>decide +kernel
theorem t11_radius : -129*s≤100*(frac 33 2672 2680).lo ∧ 100*(frac 33 2672 2680).hi≤129*s:=by decide +kernel
def t12 : Nat→ZBox
 | 0=>⟨0x1b4b8b9bf60bc58ea,0x1b5d32831ac5d9715⟩
 | 1=>⟨0x409b88c9b723f153,0x41a61a58d216b4a3⟩
 | 2=>⟨-0x69369ebd366dae,-0x1d68f7bda4bfe1⟩
 | 3=>⟨0x512c363ea6c0d342a,0x51beb762976d00d17⟩
 | 4=>⟨0xc0f471e7d66320e0,0xc34bb6158eb370fc⟩
 | 5=>⟨-0x2fa3224fa90b936ac,-0x2f6ef1c4b5e567b17⟩
 | _=>⟨0x2a317f1c2c8f7ffc0,0x2ae67043e5bf11e6b⟩
theorem t12_verified : guard false (interval 2680 2688 net) t12=true:=by decide +kernel
theorem t12_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2680 2688) (bs g)) allowance=t12 g:=by interval_cases g <;>decide +kernel
theorem t12_radius : -129*s≤100*(frac 33 2680 2688).lo ∧ 100*(frac 33 2680 2688).hi≤129*s:=by decide +kernel
def t13 : Nat→ZBox
 | 0=>⟨0x1b3f56f8d88fbbd2f,0x1b510fa6a154032bf⟩
 | 1=>⟨0x414883d65791bf1e,0x4253c93196555113⟩
 | 2=>⟨-0x40ec69e01e6903,0xf52436e1b9176⟩
 | 3=>⟨0x50c9eb5bf6c632565,0x515cba1e829c4f36a⟩
 | 4=>⟨0xc263164bb7ac5813,0xc4bbe80d032ad47f⟩
 | 5=>⟨-0x2fa7f5cf09ea79168,-0x2f735aaae529e6a75⟩
 | _=>⟨0x29b58a7d01d73afc4,0x2a701677edf69f30f⟩
theorem t13_verified : guard false (interval 2688 2696 net) t13=true:=by decide +kernel
theorem t13_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2688 2696) (bs g)) allowance=t13 g:=by interval_cases g <;>decide +kernel
theorem t13_radius : -129*s≤100*(frac 33 2688 2696).lo ∧ 100*(frac 33 2688 2696).hi≤129*s:=by decide +kernel
def t14 : Nat→ZBox
 | 0=>⟨0x1b332202d22fbf921,0x1b44ebfada46cc769⟩
 | 1=>⟨0x41f3869a2f993721,0x42ff89a7c46e7a37⟩
 | 2=>⟨-0x1987b0d9a287cf,0x3afc3f24ff72ba⟩
 | 3=>⟨0x506832d0c4a9266f8,0x50fb50f142f805192⟩
 | 4=>⟨0xc3c9baee11db300c,0xc6242ff0e1ca289d⟩
 | 5=>⟨-0x2fa8077400f01f2ed,-0x2f72eb6c4dea1e993⟩
 | _=>⟨0x2938370f038d55fbe,0x29f831957256a8a5a⟩
theorem t14_verified : guard false (interval 2696 2704 net) t14=true:=by decide +kernel
theorem t14_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2696 2704) (bs g)) allowance=t14 g:=by interval_cases g <;>decide +kernel
theorem t14_radius : -129*s≤100*(frac 33 2696 2704).lo ∧ 100*(frac 33 2696 2704).hi≤129*s:=by decide +kernel
def t15 : Nat→ZBox
 | 0=>⟨0x1b26edec8c4ae6e9d,0x1b38c8b94ea188d4f⟩
 | 1=>⟨0x429c8bef09454ed5,0x43a956c27aa9ed97⟩
 | 2=>⟨0xc58893ceca1ea,0x6504057e4f9502⟩
 | 3=>⟨0x50070ee02f36ce829,0x509a7e2485e90784e⟩
 | 4=>⟨0xc5286293b78b8668,0xc78491306cccee58⟩
 | 5=>⟨-0x2fa37c1fc445ca391,-0x2f6dc62af0c6fb5bb⟩
 | _=>⟨0x28b9f32778896fd94,0x297f33688f6df08b9⟩
theorem t15_verified : guard false (interval 2704 2712 net) t15=true:=by decide +kernel
theorem t15_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2704 2712) (bs g)) allowance=t15 g:=by interval_cases g <;>decide +kernel
theorem t15_radius : -129*s≤100*(frac 33 2704 2712).lo ∧ 100*(frac 33 2704 2712).hi≤129*s:=by decide +kernel
def t16 : Nat→ZBox
 | 0=>⟨0x1b1abbdece1d0d7c0,0x1b2ca712785cb72fa⟩
 | 1=>⟨0x4343906caed1fb4a,0x44512d501c26ad90⟩
 | 2=>⟨0x30268829225b58,0x8cea51c5b0507e⟩
 | 3=>⟨0x4fa681aa29ef247ae,0x503a43dfa594412e4⟩
 | 4=>⟨0xc67f1516f849b038,0xc8dd14715e88f7f3⟩
 | 5=>⟨-0x2f9a7bb6659297795,-0x2f640ff520306bcce⟩
 | _=>⟨0x283b28a1c304b0221,0x290589ba9c56cc8ab⟩
theorem t16_verified : guard false (interval 2712 2720 net) t16=true:=by decide +kernel
theorem t16_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 33 2712 2720) (bs g)) allowance=t16 g:=by interval_cases g <;>decide +kernel
theorem t16_radius : -129*s≤100*(frac 33 2712 2720).lo ∧ 100*(frac 33 2712 2720).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B16
