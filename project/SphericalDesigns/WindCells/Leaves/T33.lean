import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B33
namespace SphericalDesigns.Mask.Sample.B33
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b330
 | 1=>b331
 | 2=>b332
 | 3=>b333
 | 4=>b334
 | 5=>b335
 | _=>b336
theorem fromOriginal (g:Nat)(hg:g<7):checked 67 g (bs g)=true:=by
 interval_cases g
 · exact b330_check
 · exact b331_check
 · exact b332_check
 · exact b333_check
 · exact b334_check
 · exact b335_check
 · exact b336_check
def t0 : Nat→ZBox
 | 0=>⟨0x10b330c6250e27d45,0x10dd4e15cf34759b3⟩
 | 1=>⟨0xa32fe452b2ff7994,0xa4691a6e21f52aa3⟩
 | 2=>⟨0x2a5ec773346fc7,0x57af2ea0c8aaa9⟩
 | 3=>⟨0x1914761063f4ebabd,0x1995f9ba8cefbc956⟩
 | 4=>⟨0xf6e8383aff495275,0xf796e3a4d1f78ff7⟩
 | 5=>⟨-0x187763183f2d392e8,-0x1853fb2786ab5ab0e⟩
 | _=>⟨0xb4280164b8c27ce8,0xb6f5f3d711898e3e⟩
theorem t0_verified : guard false (interval 5280 5320 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 67 5280 5320) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 67 5280 5320).lo ∧ 100*(frac 67 5280 5320).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x10940153875d5098d,0x10be21b8abc1f63b8⟩
 | 1=>⟨0xa418123c8ddede85,0xa54f7c06e573bcce⟩
 | 2=>⟨0x1680cb49710d10,0x41b39c89cd9639⟩
 | 3=>⟨0x18b5d42b540bc8fb5,0x1935dfc8444495559⟩
 | 4=>⟨0xf667dd9eb5c35989,0xf7170e3d79c98743⟩
 | 5=>⟨-0x18613fcca2b5fccbc,-0x183d79abeca590b74⟩
 | _=>⟨0xb27c732268c31b4c,0xb4d7624cf7a3ca37⟩
theorem t1_verified : guard false (interval 5320 5360 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 67 5320 5360) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 67 5320 5360).lo ∧ 100*(frac 67 5320 5360).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x1074df0f95eddb456,0x109f1307c61169b6b⟩
 | 1=>⟨0xa4fdc3bda2610d3a,0xa634eebc9b796f6b⟩
 | 2=>⟨-0xd944a04589ad7,0x227c624ad916ed⟩
 | 3=>⟨0x1857e6c3347ee1aae,0x18d75de0e36dcb452⟩
 | 4=>⟨0xf5e5809bc05c62ed,0xf696089a84b5a087⟩
 | 5=>⟨-0x18473efa05050914d,-0x1820990976b42d450⟩
 | _=>⟨0xb0f7744022460f5c,0xb312450ea3f4f2f1⟩
theorem t2_verified : guard false (interval 5360 5400 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 67 5360 5400) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 67 5360 5400).lo ∧ 100*(frac 67 5360 5400).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x1055df7cf32fae095,0x10803baa021029b86⟩
 | 1=>⟨0xa5e06d88ad44c419,0xa718c7fb8101d7f5⟩
 | 2=>⟨-0x3247a216e17ddd,0x2b5c03fa1eecc⟩
 | 3=>⟨0x17fb8effd9354c662,0x187b55770e2090c34⟩
 | 4=>⟨0xf562b1b302b49c94,0xf614cacc8a0c1322⟩
 | 5=>⟨-0x182bbca2f117a481a,-0x18002b97447853c45⟩
 | _=>⟨0xafcfaabacd76d508,0xb1e5d3d3f60758f9⟩
theorem t3_verified : guard false (interval 5400 5440 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 67 5400 5440) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 67 5400 5440).lo ∧ 100*(frac 67 5400 5440).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B33
