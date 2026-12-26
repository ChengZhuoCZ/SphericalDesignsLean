import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B04
namespace SphericalDesigns.Mask.Sample.B04
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b040
 | 1=>b041
 | 2=>b042
 | 3=>b043
 | 4=>b044
 | 5=>b045
 | _=>b046
theorem fromOriginal (g:Nat)(hg:g<7):checked 9 g (bs g)=true:=by
 interval_cases g
 · exact b040_check
 · exact b041_check
 · exact b042_check
 · exact b043_check
 · exact b044_check
 · exact b045_check
 · exact b046_check
def t0 : Nat→ZBox
 | 0=>⟨-0x3f27c5fc2b94c2,0x4ba3465e912a77⟩
 | 1=>⟨-0x4bbd1af4a732e,0x5c61a921e2e6f⟩
 | 2=>⟨0xff7269e9fd98066d,0x101ab52cab21d4e8e⟩
 | 3=>⟨-0x269b1133528c08a,0x2f462a5b3589543⟩
 | 4=>⟨-0x2e2c104bebd56d,0x39bac85d1c67d4⟩
 | 5=>⟨-0x1ea98271ca3ce981,0x33310c23340230e6⟩
 | _=>⟨-0x201be476f6f7b61,0x3b2506ac9ec5f06⟩
theorem t0_verified : guard true (interval 640 800 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 9 640 800) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 9 640 800).lo ∧ 100*(frac 9 640 800).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B04
