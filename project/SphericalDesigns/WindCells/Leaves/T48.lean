import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B48
namespace SphericalDesigns.Mask.Sample.B48
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b480
 | 1=>b481
 | 2=>b482
 | 3=>b483
 | 4=>b484
 | 5=>b485
 | _=>b486
theorem fromOriginal (g:Nat)(hg:g<7):checked 97 g (bs g)=true:=by
 interval_cases g
 · exact b480_check
 · exact b481_check
 · exact b482_check
 · exact b483_check
 · exact b484_check
 · exact b485_check
 · exact b486_check
def t0 : Nat→ZBox
 | 0=>⟨0x9afbcd848f2423dc,0x9d80a0f179619e4a⟩
 | 1=>⟨0xd0cdecfe41ef129e,0xd19ac259175dcf66⟩
 | 2=>⟨-0x141a375924cda2,0xf90d92a2e01a7⟩
 | 3=>⟨0xa0b9f1a93babe984,0xa45cb57055c81237⟩
 | 4=>⟨0xd95bec1199aaa23b,0xd9eb50b8e8c3a966⟩
 | 5=>⟨-0x196edf02c2e2e8f40,-0x19285b3404e893686⟩
 | _=>⟨0x820764dd8eafa0c8,0x824409fadea97cd1⟩
theorem t0_verified : guard false (interval 7680 7700 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 97 7680 7700) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 97 7680 7700).lo ∧ 100*(frac 97 7680 7700).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x99f74d710a2a8a14,0x9c7da2b0323ae99b⟩
 | 1=>⟨0xd120eda0888f6d35,0xd1ee5066a3cf1584⟩
 | 2=>⟨-0x1bcb9d4e16315f,0x122fce271fe3c⟩
 | 3=>⟨0x9f409e7017c1bca3,0xa2e3156840e9f563⟩
 | 4=>⟨0xd921f33f905139f7,0xd9b1019ad42e72d5⟩
 | 5=>⟨-0x19822f91198951dd8,-0x1947d30c4e6630364⟩
 | _=>⟨0x8203c9d1ec219fda,0x822be5ee20f831f7⟩
theorem t1_verified : guard false (interval 7700 7720 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 97 7700 7720) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 97 7700 7720).lo ∧ 100*(frac 97 7700 7720).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x98f1c9ecb4bc37c6,0x9b79d28f51d30c1d⟩
 | 1=>⟨0xd173e631a33b2b85,0xd241de9fc99269c0⟩
 | 2=>⟨-0x21de700c9309d4,-0xbec64d7352d39⟩
 | 3=>⟨0x9dc85aa149bd63dd,0xa16a6d0b1a661a9d⟩
 | 4=>⟨0xd8e8424d1fdc1a3e,0xd976fd5e0ae87538⟩
 | 5=>⟨-0x1991b97bcef7e70ef,-0x1962d2f22607ba7dc⟩
 | _=>⟨0x820861cdcd31b809,0x8224f44dd95a864c⟩
theorem t2_verified : guard false (interval 7720 7740 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 97 7720 7740) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 97 7720 7740).lo ∧ 100*(frac 97 7720 7740).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x97eae4e7e26887b5,0x9a756d0b0fd54aa5⟩
 | 1=>⟨0xd1c6dac34ed5b9c7,0xd29571ec4ba531d3⟩
 | 2=>⟨-0x2851de3c709d06,-0x16c692f8e03471⟩
 | 3=>⟨0x9c500969f270ca4f,0x9ff2e68d2b013d83⟩
 | 4=>⟨0xd8ae95bac01d1cac,0xd93d47e2b58589b3⟩
 | 5=>⟨-0x19a127a64a1654574,-0x197911e778fb4a4f6⟩
 | _=>⟨0x820830f051611639,0x822493d4505a2693⟩
theorem t3_verified : guard false (interval 7740 7760 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 97 7740 7760) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 97 7740 7760).lo ∧ 100*(frac 97 7740 7760).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x96e342cc2c24b533,0x99706d9de7714449⟩
 | 1=>⟨0xd219ce7f2c7155ec,0xd2e902ec24ab03c6⟩
 | 2=>⟨-0x2cb411856094ec,-0x1efa587eeb7625⟩
 | 3=>⟨0x9ad8a6e927069b45,0x9e7ca3d7b20273ee⟩
 | 4=>⟨0xd8751c58cfabc06d,0xd903e1029ee1bfed⟩
 | 5=>⟨-0x19adc0cd7dd49c0b7,-0x198ab5589d63a34ff⟩
 | _=>⟨0x81f147104a00eac6,0x821e0ec3ecf5e353⟩
theorem t4_verified : guard false (interval 7760 7780 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 97 7760 7780) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 97 7760 7780).lo ∧ 100*(frac 97 7760 7780).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x95db3b9a1a41f905,0x986b195605f08a8c⟩
 | 1=>⟨0xd26cb9031ef0a6c2,0xd33c8ab3bbdcfde2⟩
 | 2=>⟨-0x2dbf2aa7d83506,-0x21eba04dadaeda⟩
 | 3=>⟨0x9962c05371bdf9dd,0x9d0844aba5b0a763⟩
 | 4=>⟨0xd83be679a8ba23a8,0xd8cadb019c359351⟩
 | 5=>⟨-0x19b742da707a2d3fa,-0x19973881cdc4731f7⟩
 | _=>⟨0x81c8be8c98554774,0x820e6c2c0e059151⟩
theorem t5_verified : guard false (interval 7780 7800 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 97 7780 7800) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 97 7780 7800).lo ∧ 100*(frac 97 7780 7800).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x94d2d92e5a91e157,0x9765e0abb2216432⟩
 | 1=>⟨0xd2bf84890e554dde,0xd3900a835727ea7d⟩
 | 2=>⟨-0x2bc5806c616905,-0x1ad7a8ded920e7⟩
 | 3=>⟨0x97ee47048917b2f1,0x9b96e4c9f33b0a69⟩
 | 4=>⟨0xd802dfe30126bbb4,0xd89256da946323b4⟩
 | 5=>⟨-0x19c03ae2dd6151fae,-0x199ddea350f218eaf⟩
 | _=>⟨0x818a9157aea69c62,0x81fefbf68043a576⟩
theorem t6_verified : guard false (interval 7800 7820 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 97 7800 7820) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 97 7800 7820).lo ∧ 100*(frac 97 7800 7820).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x93ca1d4df4a1fa56,0x96606039e72117c8⟩
 | 1=>⟨0xd3122c6a55b0e411,0xd3e375fc5c8a762e⟩
 | 2=>⟨-0x26ce4358788123,-0x10965d526d186d⟩
 | 3=>⟨0x967b539561c737fa,0x9a272f74e379f700⟩
 | 4=>⟨0xd7c9ff04796bb05a,0xd85a0840f4e237cf⟩
 | 5=>⟨-0x19c9d3a30979d270a,-0x19a344c666e765d1c⟩
 | _=>⟨0x81346ce09ad09618,0x81e290ef38695902⟩
theorem t7_verified : guard false (interval 7820 7840 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 97 7820 7840) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 97 7820 7840).lo ∧ 100*(frac 97 7820 7840).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B48
