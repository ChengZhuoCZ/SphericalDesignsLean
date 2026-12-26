import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B08
namespace SphericalDesigns.Mask.Sample.B08
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b080
 | 1=>b081
 | 2=>b082
 | 3=>b083
 | 4=>b084
 | 5=>b085
 | _=>b086
theorem fromOriginal (g:Nat)(hg:g<7):checked 17 g (bs g)=true:=by
 interval_cases g
 · exact b080_check
 · exact b081_check
 · exact b082_check
 · exact b083_check
 · exact b084_check
 · exact b085_check
 · exact b086_check
def t0 : Nat→ZBox
 | 0=>⟨0x31c133ec5ea64605,0x87e1591311f409c8⟩
 | 1=>⟨0x2d87262ec2e3e67,0x875ffce48028e74⟩
 | 2=>⟨0xffe47cebd2168b97,0x102c64c092f6abada⟩
 | 3=>⟨0x14f98bd8a19983bac,0x2f45fad09317b0329⟩
 | 4=>⟨0x136083c526952484,0x2f21a37a66c6271d⟩
 | 5=>⟨0xb06813958a25289db,0x12af47d0d023d01772⟩
 | _=>⟨0xabf449c8d26c8235,0x13bda89c73b21fab2⟩
theorem t0_verified : guard true (interval 1280 1440 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 17 1280 1440) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 17 1280 1440).lo ∧ 100*(frac 17 1280 1440).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B08
