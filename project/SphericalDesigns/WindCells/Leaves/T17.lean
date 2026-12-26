import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B17
namespace SphericalDesigns.Mask.Sample.B17
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b170
 | 1=>b171
 | 2=>b172
 | 3=>b173
 | 4=>b174
 | 5=>b175
 | _=>b176
theorem fromOriginal (g:Nat)(hg:g<7):checked 35 g (bs g)=true:=by
 interval_cases g
 · exact b170_check
 · exact b171_check
 · exact b172_check
 · exact b173_check
 · exact b174_check
 · exact b175_check
 · exact b176_check
def t0 : Nat→ZBox
 | 0=>⟨0x1b0b9b48710c3fbab,0x1b2082b8479ca677f⟩
 | 1=>⟨0x43f69e10eb518a39,0x450f9320016fe0dc⟩
 | 2=>⟨0x6248079e7756e2,0xa183993467b9b0⟩
 | 3=>⟨0x4f33756c5b0b4aae1,0x4fd6a328471135a02⟩
 | 4=>⟨0xc8071046ba40a40b,0xca3d6dd44771dd3a⟩
 | 5=>⟨-0x2f99bcbe99d6165a2,-0x2f44a559ddd3b59fc⟩
 | _=>⟨0x27a690032893e4777,0x28883504c57f2c1a4⟩
theorem t0_verified : guard false (interval 2720 2730 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2720 2730) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 35 2720 2730).lo ∧ 100*(frac 35 2720 2730).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x1afc76fed502a0456,0x1b1152f68622a5c96⟩
 | 1=>⟨0x44c44274f7fc5db7,0x45d959457cb8519a⟩
 | 2=>⟨0x8e267da38252e5,0xc4619377061cf8⟩
 | 3=>⟨0x4ebd332c2578b3d99,0x4f5f537c6a3c6e9a3⟩
 | 4=>⟨0xc9a6980c733dd8f0,0xcbcd1a5484ce0618⟩
 | 5=>⟨-0x2f8164beda1de9425,-0x2f2db0016b2cfd5b6⟩
 | _=>⟨0x270da73fbd9c6365b,0x27eaddc97f041d508⟩
theorem t1_verified : guard false (interval 2730 2740 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2730 2740) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 35 2730 2740).lo ∧ 100*(frac 35 2730 2740).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x1aed5b853cd2fde1e,0x1b022b83c566f67cf⟩
 | 1=>⟨0x458ec690c40e307f,0x46a01084cd321046⟩
 | 2=>⟨0xb4c7b3a6329c3e,0xe1ebd5fbfac2ae⟩
 | 3=>⟨0x4e47e80687d780de7,0x4ee8f9bb2980d666f⟩
 | 4=>⟨0xcb39f8880eb827a9,0xcd50f7e4c5e0a7c7⟩
 | 5=>⟨-0x2f63086fa9d8c9bc1,-0x2f107b5bb786aa1e6⟩
 | _=>⟨0x2675e3cb1a9ab988c,0x274e867eb6777a035⟩
theorem t2_verified : guard false (interval 2740 2750 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2740 2750) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 35 2740 2750).lo ∧ 100*(frac 35 2740 2750).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x1ade4ac429e7cfea5,0x1af30e44ca50a71e4⟩
 | 1=>⟨0x465630bf33c99ceb,0x4763c0d5f652fbfa⟩
 | 2=>⟨0xd5af3078bbf2ee,0xf9b980256b26c2⟩
 | 3=>⟨0x4dd396d3b5e5106a5,0x4e7398b87f15ed975⟩
 | 4=>⟨0xccc165e647fa9a93,0xcec93ebfa7cd21d5⟩
 | 5=>⟨-0x2f3f09ecb71e85bb2,-0x2eed6ad193897f1c7⟩
 | _=>⟨0x25dfeb54db1cfe0e8,0x26b3d42fd81d22cc4⟩
theorem t3_verified : guard false (interval 2750 2760 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2750 2760) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 35 2750 2760).lo ∧ 100*(frac 35 2750 2760).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x1acf46833e0e8cd3b,0x1ae3fcfe455fecfa8⟩
 | 1=>⟨0x471a8a8d408f11a6,0x482475532f05d22f⟩
 | 2=>⟨0xf086734cb16eb3,0x10b879d470fb604⟩
 | 3=>⟨0x4d6042032f0c65ea6,0x4dff32e01b3e78646⟩
 | 4=>⟨0xce3d1ccc3ea6cf89,0xd0362f65c6f9511d⟩
 | 5=>⟨-0x2f15d0df5110bfa14,-0x2ec4e70f4085f2796⟩
 | _=>⟨0x254c552cb5f2e5d68,0x261b5d9c32e2beb51⟩
theorem t4_verified : guard false (interval 2760 2770 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2760 2770) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 35 2760 2770).lo ∧ 100*(frac 35 2760 2770).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x1ac05067abe304253,0x1ad4f953230ed1d58⟩
 | 1=>⟨0x47dbe06fbf42d5f3,0x48e23bedb43f0a0a⟩
 | 2=>⟨0x1051b079595a19f,0x117370d98dc159d⟩
 | 3=>⟨0x4cedeb98f895fde43,0x4d8bca329217c6df2⟩
 | 4=>⟨0xcfad615ae445662b,0xd198119e605795fa⟩
 | 5=>⟨-0x2ee7c9ce527269073,-0x2e975d5716e6f650c⟩
 | _=>⟨0x24bba9c65963945c2,0x2585aab95799690e6⟩
theorem t5_verified : guard false (interval 2770 2780 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2770 2780) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 35 2770 2780).lo ∧ 100*(frac 35 2770 2780).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x1ab169f2e2a94c70e,0x1ac604c317010966a⟩
 | 1=>⟨0x489a4176f314b679,0x499d252091dd1838⟩
 | 2=>⟨0x1135c4dde7abbc7,0x11cca2959ef816e⟩
 | 3=>⟨0x4c7c952b8ea1a1194,0x4d19604344fd4cec5⟩
 | 4=>⟨0xd1127e318a7f6da4,0xd2ef337795c069a6⟩
 | 5=>⟨-0x2eb5655ac2daf5c16,-0x2e653ec03ca0809ca⟩
 | _=>⟨0x242e6262e6ac38621,0x24f3345b6ed6f8ae1⟩
theorem t6_verified : guard false (interval 2780 2790 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2780 2790) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 35 2780 2790).lo ∧ 100*(frac 35 2780 2790).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x1aa29208a68b9e1d3,0x1ab720aa032061fd8⟩
 | 1=>⟨0x4955bf00628beb18,0x4a55a1acc7dc9dd5⟩
 | 2=>⟨0x11b58ff8b34032b,0x1203b9a30db36dc⟩
 | 3=>⟨0x4c0c1d7dd6c963a0f,0x4ca7f638d41b682d2⟩
 | 4=>⟨0xd26cc370dc1eae02,0xd43d469bfe7b35c2⟩
 | 5=>⟨-0x2e7f1dc8242ada6db,-0x2e2e875241e9d1683⟩
 | _=>⟨0x23a45815d29a89d2c,0x24646441319d8fe8f⟩
theorem t7_verified : guard false (interval 2790 2800 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2790 2800) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 35 2790 2800).lo ∧ 100*(frac 35 2790 2800).hi≤129*s:=by decide +kernel
def t8 : Nat→ZBox
 | 0=>⟨0x1a93c1f3984aacdd7,0x1aa84e3c199154f56⟩
 | 1=>⟨0x4a0e6c69bdb98525,0x4b0ce7a56c161ced⟩
 | 2=>⟨0x116228fea698703,0x11e051272015063⟩
 | 3=>⟨0x4b9c170b65d82ddd4,0x4c378cc42294eff14⟩
 | 4=>⟨0xd3bc85c6a08d7650,0xd586d3f84cc6b2f1⟩
 | 5=>⟨-0x2e455cbd6f2a88c8a,-0x2df24d78f9c8581e0⟩
 | _=>⟨0x231c15399c9999832,0x23d993db1c874c299⟩
theorem t8_verified : guard false (interval 2800 2810 net) t8=true:=by decide +kernel
theorem t8_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2800 2810) (bs g)) allowance=t8 g:=by interval_cases g <;>decide +kernel
theorem t8_radius : -129*s≤100*(frac 35 2800 2810).lo ∧ 100*(frac 35 2800 2810).hi≤129*s:=by decide +kernel
def t9 : Nat→ZBox
 | 0=>⟨0x1a8504ad011505f4b,0x1a9999549adb938ec⟩
 | 1=>⟨0x4ac2dc36af474042,0x4bc1846b3dd1ac3c⟩
 | 2=>⟨0x10a526ebd276061,0x11959c5a97d54a9⟩
 | 3=>⟨0x4b2d11ea7c4e8ec43,0x4bc8b4588249cf48e⟩
 | 4=>⟨0xd4fc8080cdb2f4ea,0xd6c67f5eb660c23e⟩
 | 5=>⟨-0x2e0a45052f7768af1,-0x2db315b83ebc91a49⟩
 | _=>⟨0x2298240d04a98b13c,0x23558baaa388181f2⟩
theorem t9_verified : guard false (interval 2810 2820 net) t9=true:=by decide +kernel
theorem t9_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2810 2820) (bs g)) allowance=t9 g:=by interval_cases g <;>decide +kernel
theorem t9_radius : -129*s≤100*(frac 35 2810 2820).lo ∧ 100*(frac 35 2810 2820).hi≤129*s:=by decide +kernel
def t10 : Nat→ZBox
 | 0=>⟨0x1a765b0110aa7bbf6,0x1a8afb2c67cfe3cd6⟩
 | 1=>⟨0x4b745162b86cb5cd,0x4c7391e92b0e6f3a⟩
 | 2=>⟨0xf953cd4e6ce9dd,0x1102cfbbe80e075⟩
 | 3=>⟨0x4abf0dd85803f59f4,0x4b5b0038a573169eb⟩
 | 4=>⟨0xd6316fa288c00f13,0xd7fcafd98a451894⟩
 | 5=>⟨-0x2dcce7856a82944b0,-0x2d71581486a41b825⟩
 | _=>⟨0x2218b83205ec379b1,0x22d6c6662c7373b3b⟩
theorem t10_verified : guard false (interval 2820 2830 net) t10=true:=by decide +kernel
theorem t10_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2820 2830) (bs g)) allowance=t10 g:=by interval_cases g <;>decide +kernel
theorem t10_radius : -129*s≤100*(frac 35 2820 2830).lo ∧ 100*(frac 35 2820 2830).hi≤129*s:=by decide +kernel
def t11 : Nat→ZBox
 | 0=>⟨0x1a67c5c1922dea385,0x1a7c71fa4128241c2⟩
 | 1=>⟨0x4c23419d6c9082c5,0x4d2327756a81137e⟩
 | 2=>⟨0xe39da05559e6e0,0x1022f22a42b9fec⟩
 | 3=>⟨0x4a520a10d7462343e,0x4aee4d267aa2dffd4⟩
 | 4=>⟨0xd75d0e583bbdecf1,0xd929bf5360723fde⟩
 | 5=>⟨-0x2d8d491b2f262c445,-0x2d2d8bf38e7a2140b⟩
 | _=>⟨0x219e029576a2c9da2,0x225cdb3e3e905b44b⟩
theorem t11_verified : guard false (interval 2830 2840 net) t11=true:=by decide +kernel
theorem t11_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2830 2840) (bs g)) allowance=t11 g:=by interval_cases g <;>decide +kernel
theorem t11_radius : -129*s≤100*(frac 35 2830 2840).lo ∧ 100*(frac 35 2830 2840).hi≤129*s:=by decide +kernel
def t12 : Nat→ZBox
 | 0=>⟨0x1a59458ba03cc989a,0x1a6dfe5c44edc3317⟩
 | 1=>⟨0x4ccfc54430e7287a,0x4dd05e4ffdca7d6b⟩
 | 2=>⟨0xc9b605eb078d85,0xefe8f6c8f01b42⟩
 | 3=>⟨0x49e60577ead026685,0x4a829a955b4003185⟩
 | 4=>⟨0xd87fba70a538973d,0xda4e0d4c10dbf951⟩
 | 5=>⟨-0x2d4be00a845bd3fb7,-0x2ce82679a0d3fe330⟩
 | _=>⟨0x212821c0242d3d002,0x21e7e9696ca4d2942⟩
theorem t12_verified : guard false (interval 2840 2850 net) t12=true:=by decide +kernel
theorem t12_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2840 2850) (bs g)) allowance=t12 g:=by interval_cases g <;>decide +kernel
theorem t12_radius : -129*s≤100*(frac 35 2840 2850).lo ∧ 100*(frac 35 2840 2850).hi≤129*s:=by decide +kernel
def t13 : Nat→ZBox
 | 0=>⟨0x1a4adad6e2e621a13,0x1a5fa0cb87f4b5948⟩
 | 1=>⟨0x4d79f5372b7dcb93,0x4e7b502bea661385⟩
 | 2=>⟨0xac2f69b581577e,0xd9f086e47aa28c⟩
 | 3=>⟨0x497afe8753f6e810e,0x4a17e72e3bffa7be4⟩
 | 4=>⟨0xd999d1d506c854bb,0xdb69f932ca992850⟩
 | 5=>⟨-0x2d09207cda0644651,-0x2ca199844a7514973⟩
 | _=>⟨0x20b7266ad34c23f44,0x21780295120cf2bbd⟩
theorem t13_verified : guard false (interval 2850 2860 net) t13=true:=by decide +kernel
theorem t13_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2850 2860) (bs g)) allowance=t13 g:=by interval_cases g <;>decide +kernel
theorem t13_radius : -129*s≤100*(frac 35 2850 2860).lo ∧ 100*(frac 35 2850 2860).hi≤129*s:=by decide +kernel
def t14 : Nat→ZBox
 | 0=>⟨0x1a3c85f64c9134ad6,0x1a51599d16c16e59d⟩
 | 1=>⟨0x4e21ea940a17b86b,0x4f2416ebe8471140⟩
 | 2=>⟨0x8ba54d037a49f0,0xc0e604cd7a9ad3⟩
 | 3=>⟨0x4910f357b08b5abc9,0x49ae3157badced69b⟩
 | 4=>⟨0xdaabb1c6d37fa047,0xdc7de1aaf5ed579f⟩
 | 5=>⟨-0x2cc57dab1d07a2f49,-0x2c5a53eb31d3fad1d⟩
 | _=>⟨0x204b14272f20c9f2f,0x210d2b9d85f7c5eea⟩
theorem t14_verified : guard false (interval 2860 2870 net) t14=true:=by decide +kernel
theorem t14_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2860 2870) (bs g)) allowance=t14 g:=by interval_cases g <;>decide +kernel
theorem t14_radius : -129*s≤100*(frac 35 2860 2870).lo ∧ 100*(frac 35 2860 2870).hi≤129*s:=by decide +kernel
def t15 : Nat→ZBox
 | 0=>⟨0x1a2e47180f126fe36,0x1a432902d82e9560c⟩
 | 1=>⟨0x4ec7be745f6436e1,0x4fcacc63060143cd⟩
 | 2=>⟨0x68b91e47caf96d,0xa570a442ac2d81⟩
 | 3=>⟨0x48a7e1a57feb3a9a8,0x4945771cc4eb46061⟩
 | 4=>⟨0xdbb5b62b67a8d498,0xdd8a23e003178725⟩
 | 5=>⟨-0x2c8164be8aba8bb39,-0x2c12bfa76c3ebe94f⟩
 | _=>⟨0x1fe3e2208a0a627b2,0x20a75d5e07598f07b⟩
theorem t15_verified : guard false (interval 2870 2880 net) t15=true:=by decide +kernel
theorem t15_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 35 2870 2880) (bs g)) allowance=t15 g:=by interval_cases g <;>decide +kernel
theorem t15_radius : -129*s≤100*(frac 35 2870 2880).lo ∧ 100*(frac 35 2870 2880).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B17
