import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B03
namespace SphericalDesigns.Mask.Sample.B03
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b030
 | 1=>b031
 | 2=>b032
 | 3=>b033
 | 4=>b034
 | 5=>b035
 | _=>b036
theorem fromOriginal (g:Nat)(hg:g<7):checked 7 g (bs g)=true:=by
 interval_cases g
 · exact b030_check
 · exact b031_check
 · exact b032_check
 · exact b033_check
 · exact b034_check
 · exact b035_check
 · exact b036_check
def t0 : Nat→ZBox
 | 0=>⟨-0x4824eba3d0abc,0x5528bc6358969⟩
 | 1=>⟨-0x74ff3202eaf2,0x8caf2ff725b9⟩
 | 2=>⟨0xfe787279d2eb6ce1,0xffd2c0542952271a⟩
 | 3=>⟨-0x3ca8760dc9cf48,0x48474bdd5e97cf⟩
 | 4=>⟨-0x6160043b5bb00,0x76864b8c47067⟩
 | 5=>⟨-0x3ab6dfd5b9bc386,0x1ddf1e8159a21ef⟩
 | _=>⟨-0x5e05667b65f39e,0x2c90e8b6b758e3⟩
theorem t0_verified : guard true (interval 480 640 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 7 480 640) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 7 480 640).lo ∧ 100*(frac 7 480 640).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B03
