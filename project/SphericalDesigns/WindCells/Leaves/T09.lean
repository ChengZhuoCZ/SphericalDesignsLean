import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B09
namespace SphericalDesigns.Mask.Sample.B09
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b090
 | 1=>b091
 | 2=>b092
 | 3=>b093
 | 4=>b094
 | 5=>b095
 | _=>b096
theorem fromOriginal (g:Nat)(hg:g<7):checked 19 g (bs g)=true:=by
 interval_cases g
 · exact b090_check
 · exact b091_check
 · exact b092_check
 · exact b093_check
 · exact b094_check
 · exact b095_check
 · exact b096_check
def t0 : Nat→ZBox
 | 0=>⟨0x81214ccf6d63850f,0xf06afc7d907cf49a⟩
 | 1=>⟨0x7f8b83155d7c452,0xf854e80f036a9ff⟩
 | 2=>⟨0xfc25541ed3ca60d3,0x100c77fcf04990b6e⟩
 | 3=>⟨0x2e6ae211605f50a72,0x4b24f2ad009d0d42f⟩
 | 4=>⟨0x2e03c65fdf009af4,0x4da0fe8dc79c3065⟩
 | 5=>⟨0x11f0a0e894859102a1,0x16f62931baf325f15a⟩
 | _=>⟨0x12d7c320dd0ccc62f,0x193fb41a88d8f5a40⟩
theorem t0_verified : guard true (interval 1440 1600 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 19 1440 1600) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 19 1440 1600).lo ∧ 100*(frac 19 1440 1600).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B09
