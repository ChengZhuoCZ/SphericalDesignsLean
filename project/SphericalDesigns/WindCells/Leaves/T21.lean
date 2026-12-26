import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B21
namespace SphericalDesigns.Mask.Sample.B21
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b210
 | 1=>b211
 | 2=>b212
 | 3=>b213
 | 4=>b214
 | 5=>b215
 | _=>b216
theorem fromOriginal (g:Nat)(hg:g<7):checked 43 g (bs g)=true:=by
 interval_cases g
 · exact b210_check
 · exact b211_check
 · exact b212_check
 · exact b213_check
 · exact b214_check
 · exact b215_check
 · exact b216_check
def t0 : Nat→ZBox
 | 0=>⟨0x17b1f1a85f2f52e87,0x17cff6e97278edaf8⟩
 | 1=>⟨0x68d07c43692ca5d3,0x69ed133caeacf8fb⟩
 | 2=>⟨0x29add1ee13ea3d,0x69900184cd7a0c⟩
 | 3=>⟨0x380956c66c0e20e82,0x38be586d042abcfb3⟩
 | 4=>⟨0xf9c459e993dabbe3,0xfa811c1eec76adb4⟩
 | 5=>⟨-0x24d0ff44a0dc7ded4,-0x2464783373457620c⟩
 | _=>⟨0x15847138d3ca431c5,0x15e09a8a20f54c7de⟩
theorem t0_verified : guard false (interval 3360 3380 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 43 3360 3380) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 43 3360 3380).lo ∧ 100*(frac 43 3360 3380).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x179ab653370516f27,0x17b88b7d85c32649e⟩
 | 1=>⟨0x69aeab41ee21f990,0x6ac877218c683651⟩
 | 2=>⟨0x319aaa9649f3c,0x3ed2008cd77eb1⟩
 | 3=>⟨0x377e4425d776b1ae5,0x3830fc8d69958db36⟩
 | 4=>⟨0xfa58a2b48618bee3,0xfb0b59391f34e7fe⟩
 | 5=>⟨-0x247f696f7e9882242,-0x2415510e98cb6d38c⟩
 | _=>⟨0x1543a3fdcd58ffb46,0x1598489407e245ac9⟩
theorem t1_verified : guard false (interval 3380 3400 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 43 3380 3400) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 43 3380 3400).lo ∧ 100*(frac 43 3380 3400).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x1783adb78f9dd9d15,0x17a15406be192eacd⟩
 | 1=>⟨0x6a8a14ccee8a979a,0x6ba15d8438087f67⟩
 | 2=>⟨-0x23c9e586b2e970,0x12fe33197f809f⟩
 | 3=>⟨0x36f548c8a71d66ccb,0x37a5c45aad65b26b2⟩
 | 4=>⟨0xfae4a82bc6ad523e,0xfb8e24e5f277816e⟩
 | 5=>⟨-0x242dfeafbffa34cdd,-0x23c6af782f8f77684⟩
 | _=>⟨0x150804ee9c2795c8e,0x1555c5bea872fae5e⟩
theorem t2_verified : guard false (interval 3400 3420 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 43 3400 3420) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 43 3400 3420).lo ∧ 100*(frac 43 3400 3420).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x176cd26b728c2f53f,0x178a5024aff72f2f6⟩
 | 1=>⟨0x6b62f28911c7f1bd,0x6c782e50c52d794b⟩
 | 2=>⟨-0x48e379f9163510,-0x17683e264cf853⟩
 | 3=>⟨0x366e28eb492413d70,0x371ca56c52d4d7ba3⟩
 | 4=>⟨0xfb691604abd53082,0xfc0ab50733e70022⟩
 | 5=>⟨-0x23ddd7bc1f591c9f4,-0x23796d89ecc49832a⟩
 | _=>⟨0x14d0bd6aef7073656,0x1518c177c17d80df7⟩
theorem t3_verified : guard false (interval 3420 3440 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 43 3420 3440) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 43 3420 3440).lo ∧ 100*(frac 43 3420 3440).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x17560d2f349cd0718,0x17737ec637f90f2b1⟩
 | 1=>⟨0x6c397a1153d76775,0x6d4e03d04a613943⟩
 | 2=>⟨-0x6c4102174e91bf,-0x3e0e6df4c2d4ba⟩
 | 3=>⟨0x35e7f0a174319976f,0x369593fe9c3f16768⟩
 | 4=>⟨0xfbe68aacfce7cecf,0xfc8454ccd57b19c4⟩
 | 5=>⟨-0x238ffacc88c91a91f,-0x232d38cbedb55d2a8⟩
 | _=>⟨0x149b7ae05799b2eb6,0x14e0bc1cbade1cde4⟩
theorem t4_verified : guard false (interval 3440 3460 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 43 3440 3460) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 43 3440 3460).lo ∧ 100*(frac 43 3440 3460).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x173f7712d0240da12,0x175cf8ce09aac4b16⟩
 | 1=>⟨0x6d0cb461b2f6d4f7,0x6e21d5ebf77d58b7⟩
 | 2=>⟨-0x89bfd651f75dd2,-0x5b33303b3ac110⟩
 | 3=>⟨0x3563aea2a3ad6679d,0x36119bd4fd59313a6⟩
 | 4=>⟨0xfc5a227bce78d3c1,0xfcf7ee7bb6e7da26⟩
 | 5=>⟨-0x234750f55d0d8745a,-0x22e440e57914e38e7⟩
 | _=>⟨0x1469f856601e323fc,0x14af4eccd9cf036ea⟩
theorem t5_verified : guard false (interval 3460 3480 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 43 3460 3480) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 43 3460 3480).lo ∧ 100*(frac 43 3460 3480).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x17290d547fcd59531,0x1746a568a9030c5d3⟩
 | 1=>⟨0x6dddc86e26ad0818,0x6ef3cbf59ce078e2⟩
 | 2=>⟨-0x9ff4f1702dd673,-0x6f7b5e6ff2bd49⟩
 | 3=>⟨0x34e1535c10a230fd1,0x358fc32f4521291cf⟩
 | 4=>⟨0xfcc750edaecddc35,0xfd65f9488a3d7d2f⟩
 | 5=>⟨-0x23034e92450a978f3,-0x229f2d5670478ce6c⟩
 | _=>⟨0x143b52b1b82d833b6,0x1481984c5a5e758f7⟩
theorem t6_verified : guard false (interval 3480 3500 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 43 3480 3500) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 43 3480 3500).lo ∧ 100*(frac 43 3480 3500).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x1712cd0a3ee31add5,0x17307d4a67373d45f⟩
 | 1=>⟨0x6ead05537fc05e1b,0x6fc40030d22d0f45⟩
 | 2=>⟨-0xadc599feff375b,-0x7a61f973390e62⟩
 | 3=>⟨0x3460d02e6a36db508,0x350fcaadc838aa9b3⟩
 | 4=>⟨0xfd2f084c94bad650,0xfdcec8c2cc8d5667⟩
 | 5=>⟨-0x22c42a6dd5db19acf,-0x225e873602a6113b4⟩
 | _=>⟨0x140eaeb70c2da03fa,0x14565dfdc0f3701f5⟩
theorem t7_verified : guard false (interval 3500 3520 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 43 3500 3520) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 43 3500 3520).lo ∧ 100*(frac 43 3500 3520).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B21
