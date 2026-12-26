import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B12
namespace SphericalDesigns.Mask.Sample.B12
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b120
 | 1=>b121
 | 2=>b122
 | 3=>b123
 | 4=>b124
 | 5=>b125
 | _=>b126
theorem fromOriginal (g:Nat)(hg:g<7):checked 25 g (bs g)=true:=by
 interval_cases g
 · exact b120_check
 · exact b121_check
 · exact b122_check
 · exact b123_check
 · exact b124_check
 · exact b125_check
 · exact b126_check
def t0 : Nat→ZBox
 | 0=>⟨0x1a3eaaf6730e59e39,0x1d482da8dd32c54a2⟩
 | 1=>⟨0x189f53bdce129e22,0x194c8062c5e902eb⟩
 | 2=>⟨0xc20c988995beb01d,0x10a8b5a82f0398e24⟩
 | 3=>⟨0x6d6c61baf96f57467,0x70af00c2479525708⟩
 | 4=>⟨0x5fe371f3ac08aee0,0x67cbde8ea3e5d557⟩
 | 5=>⟨0x3643ea21d2eb0edcb,0xb726cd493ba36b92a⟩
 | _=>⟨-0x1ea53c9e91d4bc89,0x40f4634248665fc4⟩
theorem t0_verified : guard true (interval 1920 2080 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 25 1920 2080) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 25 1920 2080).lo ∧ 100*(frac 25 1920 2080).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B12
