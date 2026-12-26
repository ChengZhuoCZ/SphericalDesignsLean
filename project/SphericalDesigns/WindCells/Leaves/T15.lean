import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B15
namespace SphericalDesigns.Mask.Sample.B15
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b150
 | 1=>b151
 | 2=>b152
 | 3=>b153
 | 4=>b154
 | 5=>b155
 | _=>b156
theorem fromOriginal (g:Nat)(hg:g<7):checked 31 g (bs g)=true:=by
 interval_cases g
 · exact b150_check
 · exact b151_check
 · exact b152_check
 · exact b153_check
 · exact b154_check
 · exact b155_check
 · exact b156_check
def t0 : Nat→ZBox
 | 0=>⟨0x1c081dd5cc98b802b,0x1ceabf2cce2e5ec82⟩
 | 1=>⟨0x262152f83cd0fe71,0x363c17650abb0372⟩
 | 2=>⟨-0xd014cc1006a7b90,0x19a921f7baa4be8f⟩
 | 3=>⟨0x5776365672b3fce3a,0x603e610ccae7024fb⟩
 | 4=>⟨0x80897f0225162dd5,0xa96a09a6a0ad7526⟩
 | 5=>⟨-0x2f8217b27a63531f1,-0x2025c5e32f3e30866⟩
 | _=>⟨0x2960ac6922d25eef3,0x34920234fc4220422⟩
theorem t0_verified : guard true (interval 2400 2560 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 31 2400 2560) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 31 2400 2560).lo ∧ 100*(frac 31 2400 2560).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B15
