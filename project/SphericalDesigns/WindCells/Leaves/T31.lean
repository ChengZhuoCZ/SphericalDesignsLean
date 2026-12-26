import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B31
namespace SphericalDesigns.Mask.Sample.B31
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b310
 | 1=>b311
 | 2=>b312
 | 3=>b313
 | 4=>b314
 | 5=>b315
 | _=>b316
theorem fromOriginal (g:Nat)(hg:g<7):checked 63 g (bs g)=true:=by
 interval_cases g
 · exact b310_check
 · exact b311_check
 · exact b312_check
 · exact b313_check
 · exact b314_check
 · exact b315_check
 · exact b316_check
def t0 : Nat→ZBox
 | 0=>⟨0x11b07f746fdee482d,0x11dacaeda066c2c72⟩
 | 1=>⟨0x9b9a6178d56b355d,0x9ce000eaccb39aed⟩
 | 2=>⟨-0x46ac5f93bd5c8a,-0x28435d0f60655a⟩
 | 3=>⟨0x1c44b25c321d3582f,0x1cd565506b7535f64⟩
 | 4=>⟨0xfab0e6d5ab75253f,0xfb4934e0e0abc3a9⟩
 | 5=>⟨-0x196632b2acd197545,-0x192626664ff33031b⟩
 | _=>⟨0xc1d365d7ada08181,0xc34c1ef44517ea9c⟩
theorem t0_verified : guard false (interval 4960 5000 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 63 4960 5000) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 63 4960 5000).lo ∧ 100*(frac 63 4960 5000).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x11905025df058b2d6,0x11ba7cba5a67883c7⟩
 | 1=>⟨0x9c92fe575ca04b0d,0x9dd83bcd8f6503e0⟩
 | 2=>⟨-0x50f0e9c4c14611,-0x421029c481e17b⟩
 | 3=>⟨0x1bd7fddc35e3514a2,0x1c66aa283090e6cd9⟩
 | 4=>⟨0xfa3c6c141e2672ae,0xfad53c2cead17d13⟩
 | 5=>⟨-0x193520326134bfc4c,-0x18fb6ee1949e7117b⟩
 | _=>⟨0xc0d84b4ba94f3560,0xc2375d125b83a9b1⟩
theorem t1_verified : guard false (interval 5000 5040 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 63 5000 5040) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 63 5000 5040).lo ∧ 100*(frac 63 5000 5040).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x117038f32fa3f9301,0x119a6a3d214ebeb78⟩
 | 1=>⟨0x9d8a4d64e78a0032,0x9ecfe8702ca12191⟩
 | 2=>⟨-0x4a9f71634767db,-0x33e266e1a347af⟩
 | 3=>⟨0x1b6c349d3f9314298,0x1bfa0f4f987a0ab54⟩
 | 4=>⟨0xf9c7762beff51ebc,0xfa611e7353f42a58⟩
 | 5=>⟨-0x1908cd431034be065,-0x18d2d2a34c6a996ff⟩
 | _=>⟨0xbfaf608aeaab7dc4,0xc13076f266db7cc8⟩
theorem t2_verified : guard false (interval 5040 5080 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 63 5040 5080) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 63 5040 5080).lo ∧ 100*(frac 63 5040 5080).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x11504fa4094ebbb6d,0x117aa8237cf3193ed⟩
 | 1=>⟨0x9e7f60a7a5a1c47d,0x9fc63340448b3fb7⟩
 | 2=>⟨-0x3d2f6890b184d1,-0x107d0b8928baf5⟩
 | 3=>⟨0x1b0260b586a8c9fd0,0x1b909973894b3ed5a⟩
 | 4=>⟨0xf951ba896303800e,0xf9ecd732afc8665e⟩
 | 5=>⟨-0x18e68b10354ccadcb,-0x18b0767fff989f42b⟩
 | _=>⟨0xbe39398e51aa79d2,0xc015d91e29b54474⟩
theorem t3_verified : guard false (interval 5080 5120 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 63 5080 5120) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 63 5080 5120).lo ∧ 100*(frac 63 5080 5120).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B31
