import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B22
namespace SphericalDesigns.Mask.Sample.B22
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b220
 | 1=>b221
 | 2=>b222
 | 3=>b223
 | 4=>b224
 | 5=>b225
 | _=>b226
theorem fromOriginal (g:Nat)(hg:g<7):checked 45 g (bs g)=true:=by
 interval_cases g
 · exact b220_check
 · exact b221_check
 · exact b222_check
 · exact b223_check
 · exact b224_check
 · exact b225_check
 · exact b226_check
def t0 : Nat→ZBox
 | 0=>⟨0x16fd4954f4ada66f2,0x171a0aac5572ba377⟩
 | 1=>⟨0x6f7f62b5ae13f151,0x708bfe9f1a87c3e6⟩
 | 2=>⟨-0xac17b70f02c0bd,-0x81eaa4bef41563⟩
 | 3=>⟨0x33e88306d8a94d333,0x348cc89cb4cc32c32⟩
 | 4=>⟨0xfda07f0ba0b3fe73,0xfe1f101b8672042c⟩
 | 5=>⟨-0x227de36e402c730a5,-0x223312639bf29e38c⟩
 | _=>⟨0x13eb4e1bf6c1bd832,0x14268d3a2d5763bb1⟩
theorem t0_verified : guard false (interval 3520 3540 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 45 3520 3540) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 45 3520 3540).lo ∧ 100*(frac 45 3520 3540).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x16e76ccc0034f9d73,0x170414228aaa4cbfe⟩
 | 1=>⟨0x704c7cd566ffc15d,0x7157838e48eb34e3⟩
 | 2=>⟨-0xa47b65509f093b,-0x7cd36a89ce42b0⟩
 | 3=>⟨0x336cb5553761f41d9,0x340f2ae9f04864411⟩
 | 4=>⟨0xfe01c5c073cbe942,0xfe7a4bf26e012b8c⟩
 | 5=>⟨-0x2244540b6adbd6249,-0x2200520563d7a5943⟩
 | _=>⟨0x13c1b1a7275282671,0x13fc355743dd4e9c3⟩
theorem t1_verified : guard false (interval 3540 3560 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 45 3540 3560) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 45 3540 3560).lo ∧ 100*(frac 45 3540 3560).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x16d1af533d09a643d,0x16ee40bd848faed29⟩
 | 1=>⟨0x7117e813fb4eccad,0x72215a82af7b9886⟩
 | 2=>⟨-0x94b02d6cec7210,-0x6ea15ce28b7e8a⟩
 | 3=>⟨0x32f28f40404ba3bdf,0x33934569e3f3d3cb3⟩
 | 4=>⟨0xfe5e35b66af963dd,0xfed0b8ace9ca23f0⟩
 | 5=>⟨-0x220fe3f774a462497,-0x21d1fb21975ce4c35⟩
 | _=>⟨0x1397bb1168582dbe1,0x13d1eb9ccfb645090⟩
theorem t2_verified : guard false (interval 3560 3580 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 45 3560 3580) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 45 3560 3580).lo ∧ 100*(frac 45 3560 3580).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x16bc0b5ee5e6a28ca,0x16d88d57175f89007⟩
 | 1=>⟨0x71e1a210ad80f7dc,0x72e9abe747a32eec⟩
 | 2=>⟨-0x7de89c6f408e30,-0x57e7e5aa21ed95⟩
 | 3=>⟨0x3279d957618df7212,0x331909b6c8a5d2541⟩
 | 4=>⟨0xfeb5de575010dc8f,0xff22dc7fe5b38175⟩
 | 5=>⟨-0x21e0378e8356f77c5,-0x21a73483845358013⟩
 | _=>⟨0x136cb5d7dfb7248a6,0x13a70957507f9c17d⟩
theorem t3_verified : guard false (interval 3580 3600 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 45 3580 3600) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 45 3580 3600).lo ∧ 100*(frac 45 3580 3600).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x16a6737897c30b537,0x16c2f7110fe79d27a⟩
 | 1=>⟨0x72a9a26cb1b5254f,0x73b13835a7ce1204⟩
 | 2=>⟨-0x618c594153291d,-0x381e60fd3cd650⟩
 | 3=>⟨0x3201d723508d3a775,0x32a06a5ae17a55622⟩
 | 4=>⟨0xff08c16cd162eceb,0xff72de5b27d4d201⟩
 | 5=>⟨-0x21b4c2e8021ab049e,-0x217e11c764a951321⟩
 | _=>⟨0x133f8356a0059ff8a,0x137b02dba5602fe91⟩
theorem t4_verified : guard false (interval 3600 3620 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 45 3600 3620) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 45 3600 3620).lo ∧ 100*(frac 45 3600 3620).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x1690f46325c053dc8,0x16ad89c124d55a234⟩
 | 1=>⟨0x736edace93aba745,0x7476fc84931ea1a4⟩
 | 2=>⟨-0x43840f8a21faa3,-0x14b29221428e1b⟩
 | 3=>⟨0x318b5c2ab0b12acd2,0x322a36ec36b9b7b53⟩
 | 4=>⟨0xff5424ded881d41f,0xffbe0d68c1c7db2b⟩
 | 5=>⟨-0x218e9bc4c88973731,-0x2157ce0cd67adef5d⟩
 | _=>⟨0x1310a2d4ddb2675ae,0x134e52de7afb64171⟩
theorem t5_verified : guard false (interval 3620 3640 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 45 3620 3640) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 45 3620 3640).lo ∧ 100*(frac 45 3620 3640).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x167b8c40ebdddc2c4,0x169837676d1af8577⟩
 | 1=>⟨0x743201cda69450ab,0x753aeaa89b6f0f18⟩
 | 2=>⟨-0x23ac622d862c60,0x104d9d8fe648d0⟩
 | 3=>⟨0x31165d4dcabfa6c3f,0x31b5b073363a53af7⟩
 | 4=>⟨0xff9a1a29b3507cbd,0x100045d2627ac8d26⟩
 | 5=>⟨-0x216b39f3764ecdaad,-0x213377c6eab0b352c⟩
 | _=>⟨0x12e0061da68a82337,0x13204903f7af7d3be⟩
theorem t6_verified : guard false (interval 3640 3660 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 45 3640 3660) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 45 3640 3660).lo ∧ 100*(frac 45 3640 3660).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x16663a04e1f76f065,0x1682fc1c8387e8788⟩
 | 1=>⟨0x74f3371976bcc3fb,0x75fcf20f18d4bec8⟩
 | 2=>⟨-0x3a939c654a103,0x34c6339ab7efc9⟩
 | 3=>⟨0x30a2d243cba2fbaf2,0x3142a3b1ee81efdd6⟩
 | 4=>⟨0xffdb145bf684e01d,0x10045bea31464257e⟩
 | 5=>⟨-0x2149633bd338ba18c,-0x21102b6a4d542f8c0⟩
 | _=>⟨0x12adcb90805aa65bd,0x12f0be6e9240eb0e1⟩
theorem t7_verified : guard false (interval 3660 3680 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 45 3660 3680) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 45 3660 3680).lo ∧ 100*(frac 45 3660 3680).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B22
