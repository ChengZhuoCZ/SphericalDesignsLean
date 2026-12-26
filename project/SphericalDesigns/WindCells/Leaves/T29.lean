import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B29
namespace SphericalDesigns.Mask.Sample.B29
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b290
 | 1=>b291
 | 2=>b292
 | 3=>b293
 | 4=>b294
 | 5=>b295
 | _=>b296
theorem fromOriginal (g:Nat)(hg:g<7):checked 59 g (bs g)=true:=by
 interval_cases g
 · exact b290_check
 · exact b291_check
 · exact b292_check
 · exact b293_check
 · exact b294_check
 · exact b295_check
 · exact b296_check
def t0 : Nat→ZBox
 | 0=>⟨0x12b9b7149f624973f,0x12e4bf84dbc5a4db9⟩
 | 1=>⟨0x93781e8186777651,0x94d1ce33b60dc260⟩
 | 2=>⟨-0x22888edd7070d2,0x1cd81ce950fc74⟩
 | 3=>⟨0x1ff8f6831945c9f91,0x209cea168bc7b4402⟩
 | 4=>⟨0xfe1711ba3cb863bf,0xfe93c3f3fd444f51⟩
 | 5=>⟨-0x1a9240dd75df952eb,-0x1a678f4d5202c198e⟩
 | _=>⟨0xd2c409ab05c8923f,0xd66c7fbcc00b11e9⟩
theorem t0_verified : guard false (interval 4640 4680 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 59 4640 4680) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 59 4640 4680).lo ∧ 100*(frac 59 4640 4680).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x1297e6f91d99b94e4,0x12c2e72ad9a29375f⟩
 | 1=>⟨0x94883599fac63987,0x95def08bda2b6fd4⟩
 | 2=>⟨0xe2f9992358887,0x3e40d8f53ed992⟩
 | 3=>⟨0x1f7a168d0452c6851,0x201bb708e8bc87456⟩
 | 4=>⟨0xfdb8c45087fa92ce,0xfe361e772575a907⟩
 | 5=>⟨-0x1a70174ce6afe6091,-0x1a493caa09d1bf5c9⟩
 | _=>⟨0xd02c7747a9912a6c,0xd3ca34c0589b687a⟩
theorem t1_verified : guard false (interval 4680 4720 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 59 4680 4720) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 59 4680 4720).lo ∧ 100*(frac 59 4680 4720).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x127628071772f4ea4,0x12a137e642a22d359⟩
 | 1=>⟨0x9594dae1e4b23e24,0x96ea8845d57e55a3⟩
 | 2=>⟨0x34e9702a237796,0x5b34cac34ccde6⟩
 | 3=>⟨0x1efc4b6ecb3323cd0,0x1f9cf9fce3a4c8332⟩
 | 4=>⟨0xfd538bbf55f8d138,0xfdd445cd8b45cb19⟩
 | 5=>⟨-0x1a51b3ff983f840e7,-0x1a2a59726bebe29d0⟩
 | _=>⟨0xcd3fb276240332b2,0xd0f7c0500217a1ce⟩
theorem t2_verified : guard false (interval 4720 4760 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 59 4720 4760) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 59 4720 4760).lo ∧ 100*(frac 59 4720 4760).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x12548f93f5be30834,0x127fc5d83a82f5375⟩
 | 1=>⟨0x969bd1537205212d,0x97f27e8b28cfbb43⟩
 | 2=>⟨0x3f76becac557a2,0x670f6bdc711d86⟩
 | 3=>⟨0x1e80d7e1cdf2a0d80,0x1f21ed1fcdaceab6b⟩
 | 4=>⟨0xfce9c617adeca9ed,0xfd706c51cda80232⟩
 | 5=>⟨-0x1a33573b714c7f629,-0x1a07acf31a0f0bcf6⟩
 | _=>⟨0xca51a51a7375adbf,0xce24f75b35d5ac62⟩
theorem t3_verified : guard false (interval 4760 4800 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 59 4760 4800) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 59 4760 4800).lo ∧ 100*(frac 59 4760 4800).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B29
