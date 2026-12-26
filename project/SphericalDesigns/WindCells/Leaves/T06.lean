import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B06
namespace SphericalDesigns.Mask.Sample.B06
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b060
 | 1=>b061
 | 2=>b062
 | 3=>b063
 | 4=>b064
 | 5=>b065
 | _=>b066
theorem fromOriginal (g:Nat)(hg:g<7):checked 13 g (bs g)=true:=by
 interval_cases g
 · exact b060_check
 · exact b061_check
 · exact b062_check
 · exact b063_check
 · exact b064_check
 · exact b065_check
 · exact b066_check
def t0 : Nat→ZBox
 | 0=>⟨-0xd6a683ee843b11,0x12e520eda1c47e76⟩
 | 1=>⟨-0x45fada175514f,0x1216aea7fda5a96⟩
 | 2=>⟨0xfdf39c1acaf1a9bd,0xffdb169db58520a8⟩
 | 3=>⟨0x3e7d6e553b96fac,0x86fdaf5b71975bb1⟩
 | 4=>⟨0x7dd6ead62cdb50,0x812ce4bd88d9375⟩
 | 5=>⟨0xacef54479117c472,0x4fbbfbebad3655377⟩
 | _=>⟨0xaa4f3d035c180e7,0x4a1bccadeefd5932⟩
theorem t0_verified : guard true (interval 960 1120 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 13 960 1120) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 13 960 1120).lo ∧ 100*(frac 13 960 1120).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B06
