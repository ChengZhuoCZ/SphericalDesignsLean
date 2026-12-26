import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B01
namespace SphericalDesigns.Mask.Sample.B01
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b010
 | 1=>b011
 | 2=>b012
 | 3=>b013
 | 4=>b014
 | 5=>b015
 | _=>b016
theorem fromOriginal (g:Nat)(hg:g<7):checked 3 g (bs g)=true:=by
 interval_cases g
 · exact b010_check
 · exact b011_check
 · exact b012_check
 · exact b013_check
 · exact b014_check
 · exact b015_check
 · exact b016_check
def t0 : Nat→ZBox
 | 0=>⟨-0x14ac7ca1a1aa1,0x8a8d565f18e6⟩
 | 1=>⟨-0x335bc144b262,0x180ae1118329⟩
 | 2=>⟨0x1001efa22667d62f1,0x10175946ee0dfebf0⟩
 | 3=>⟨-0x290bd805152d7a,0x10043b9e10f3c3⟩
 | 4=>⟨-0x66bcde3c0608c,0x2dd4607c0e523⟩
 | 5=>⟨-0x91ab540e59673a,0x1a3090bb2d04a7⟩
 | _=>⟨-0x17813d98b5c7e2,0x4eaf21bb7bc25⟩
theorem t0_verified : guard true (interval 160 320 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 3 160 320) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 3 160 320).lo ∧ 100*(frac 3 160 320).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B01
