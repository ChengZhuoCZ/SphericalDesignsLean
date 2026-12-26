import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B05
namespace SphericalDesigns.Mask.Sample.B05
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b050
 | 1=>b051
 | 2=>b052
 | 3=>b053
 | 4=>b054
 | 5=>b055
 | _=>b056
theorem fromOriginal (g:Nat)(hg:g<7):checked 11 g (bs g)=true:=by
 interval_cases g
 · exact b050_check
 · exact b051_check
 · exact b052_check
 · exact b053_check
 · exact b054_check
 · exact b055_check
 · exact b056_check
def t0 : Nat→ZBox
 | 0=>⟨-0x13d396f384dc360,0x3be6266460eac6f⟩
 | 1=>⟨-0x117157a2166ee1,0x3e417ed484732c⟩
 | 2=>⟨0xff5dcf29f3523559,0x101cf771540fa57c4⟩
 | 3=>⟨-0x86e1f9be7e47f6b,0x1f32d9d63661233c⟩
 | 4=>⟨-0x6f495af9d5b0bf,0x206ada80a1aef04⟩
 | 5=>⟨-0x37dbf690a6433a6a,0x16c7481af281858f5⟩
 | _=>⟨-0x1fdb8e97551248a,0x16209d568c5b2bd1⟩
theorem t0_verified : guard true (interval 800 960 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 11 800 960) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 11 800 960).lo ∧ 100*(frac 11 800 960).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B05
