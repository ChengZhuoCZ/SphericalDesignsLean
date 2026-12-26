import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B20
namespace SphericalDesigns.Mask.Sample.B20
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b200
 | 1=>b201
 | 2=>b202
 | 3=>b203
 | 4=>b204
 | 5=>b205
 | _=>b206
theorem fromOriginal (g:Nat)(hg:g<7):checked 41 g (bs g)=true:=by
 interval_cases g
 · exact b200_check
 · exact b201_check
 · exact b202_check
 · exact b203_check
 · exact b204_check
 · exact b205_check
 · exact b206_check
def t0 : Nat→ZBox
 | 0=>⟨0x18729db1f092058cc,0x1891c947e8dcbbf13⟩
 | 1=>⟨0x61636edc4c3de328,0x629e8c5558d6d454⟩
 | 2=>⟨0x5d4d74d82b9b53,0x8de6bd687c944f⟩
 | 3=>⟨0x3cb1190d04cbca09a,0x3d78e9a8e170f6652⟩
 | 4=>⟨0xf3aa583cf1264f43,0xf4d2b033694d820f⟩
 | 5=>⟨-0x26e818f1aba9525fa,-0x2692df1a7050433a0⟩
 | _=>⟨0x18401da747e19293e,0x18c48197e14795168⟩
theorem t0_verified : guard false (interval 3200 3220 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 41 3200 3220) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 41 3200 3220).lo ∧ 100*(frac 41 3200 3220).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x1859f3a251ec8dd7b,0x187900784d79b9d6e⟩
 | 1=>⟨0x625e916914443666,0x639548658a517dec⟩
 | 2=>⟨0x838d52b08919a9,0xa55cee3ad95c50⟩
 | 3=>⟨0x3c143c7809deda2be,0x3cd9a882672833a60⟩
 | 4=>⟨0xf4979e613487fbf0,0xf5b03fa328f2d5bf⟩
 | 5=>⟨-0x26b11aa022554de91,-0x265c38ae3e9863fc0⟩
 | _=>⟨0x17dca986f77d685a7,0x185da1f732027f1e7⟩
theorem t1_verified : guard false (interval 3220 3240 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 41 3220 3240) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 41 3220 3240).lo ∧ 100*(frac 41 3220 3240).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x18416e5e3af94a3b0,0x18605b612797effee⟩
 | 1=>⟨0x6355a0c68bfbc21e,0x64880eb12880cd11⟩
 | 2=>⟨0x9f72c5ca8af15a,0xb254a60d613b6d⟩
 | 3=>⟨0x3b79a9cdd10fb86c9,0x3c3cb46b13ec672eb⟩
 | 4=>⟨0xf577e95e0d6904da,0xf6815e045f0ed10c⟩
 | 5=>⟨-0x267682db558b4cc91,-0x2621a3194d26700f7⟩
 | _=>⟨0x177ad9e602260601e,0x17f817d6252e656f8⟩
theorem t2_verified : guard false (interval 3240 3260 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 41 3240 3260) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 41 3240 3260).lo ∧ 100*(frac 41 3240 3260).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x18290cfa97fb79356,0x1847dc8886a408594⟩
 | 1=>⟨0x6448ae2c3fb0ba21,0x6577478a857aa3e2⟩
 | 2=>⟨0xafe8ba7a93b529,0xb8400794f8deea⟩
 | 3=>⟨0x3ae12c916f4241f0c,0x3ba2084dea599f904⟩
 | 4=>⟨0xf64b9fcae05c6b6d,0xf74778ba2ce79529⟩
 | 5=>⟨-0x2637b6f8ed0a2c262,-0x25e25af208a34401c⟩
 | _=>⟨0x171b5162e6ac9f9e0,0x1794cc982a469940f⟩
theorem t3_verified : guard false (interval 3260 3280 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 41 3260 3280) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 41 3260 3280).lo ∧ 100*(frac 41 3260 3280).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x1810be25b4e01f2e7,0x182f86aaca34e20c8⟩
 | 1=>⟨0x6537d42c181fb48a,0x6664c8d2b6a12297⟩
 | 2=>⟨0xa9e614ad3d2a43,0xb58da88bd892fa⟩
 | 3=>⟨0x3a49b43a00179e3be,0x3b09a0182fded383f⟩
 | 4=>⟨0xf7133c719e68f51c,0xf80849e790d96b8d⟩
 | 5=>⟨-0x25f49ce0d35fe1528,-0x259c51c0c32fbaf38⟩
 | _=>⟨0x16bd3909563fff358,0x1734a489f9b55a22d⟩
theorem t4_verified : guard false (interval 3280 3300 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 41 3280 3300) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 41 3280 3300).lo ∧ 100*(frac 41 3280 3300).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x17f89b1c0d6a3b0cd,0x18177532c0762a756⟩
 | 1=>⟨0x66212bed936eaafd,0x674ea5e3971c85b2⟩
 | 2=>⟨0x95002ea3940cd4,0xadf9e9c98ace1c⟩
 | 3=>⟨0x39b479b7ad0fffc65,0x3a74b45253b9aa7c2⟩
 | 4=>⟨0xf7c910fc2ec8eaa7,0xf8be02b4509d5c12⟩
 | 5=>⟨-0x25afb2dc8a564bb51,-0x25523745b20282905⟩
 | _=>⟨0x16631e09337938b8e,0x16dad24d4e90dc8dc⟩
theorem t5_verified : guard false (interval 3300 3320 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 41 3300 3320) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 41 3300 3320).lo ∧ 100*(frac 41 3300 3320).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x17e0a62134c04526b,0x17ff96f632bb8baf7⟩
 | 1=>⟨0x6706a657a6098451,0x68351200664ecd58⟩
 | 2=>⟨0x765ec123bdda99,0x9d7ed23d2bf5ac⟩
 | 3=>⟨0x3921780c63b6c3de6,0x39e2359f33845246b⟩
 | 4=>⟨0xf8732fb727b1b49f,0xf969547683ca387c⟩
 | 5=>⟨-0x25678876535f792d9,-0x25048eab005247be6⟩
 | _=>⟨0x160d9dd704eb88b0b,0x168658079a701408d⟩
theorem t6_verified : guard false (interval 3320 3340 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 41 3320 3340) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 41 3320 3340).lo ∧ 100*(frac 41 3320 3340).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x17c8e14b31269bc2d,0x17e7ea53e11b5bc89⟩
 | 1=>⟨0x67e8c6b51bd81ef0,0x69184254a7326dc6⟩
 | 2=>⟨0x4fc32b8fda6c12,0x84f4afb5a68553⟩
 | 3=>⟨0x3890a9921663d5ac9,0x3951ee10f9c7fb583⟩
 | 4=>⟨0xf9133b26438e41e4,0xfa0aebd302cf9ee3⟩
 | 5=>⟨-0x251c88728bafe2fb4,-0x24b418f80943c4b97⟩
 | _=>⟨0x15bd3a0be2817a31e,0x1637602b37d24a5ba⟩
theorem t7_verified : guard false (interval 3340 3360 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 41 3340 3360) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 41 3340 3360).lo ∧ 100*(frac 41 3340 3360).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B20
