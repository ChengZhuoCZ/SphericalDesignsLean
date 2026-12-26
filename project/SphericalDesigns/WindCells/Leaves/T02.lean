import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B02
namespace SphericalDesigns.Mask.Sample.B02
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b020
 | 1=>b021
 | 2=>b022
 | 3=>b023
 | 4=>b024
 | 5=>b025
 | _=>b026
theorem fromOriginal (g:Nat)(hg:g<7):checked 5 g (bs g)=true:=by
 interval_cases g
 · exact b020_check
 · exact b021_check
 · exact b022_check
 · exact b023_check
 · exact b024_check
 · exact b025_check
 · exact b026_check
def t0 : Nat→ZBox
 | 0=>⟨-0x1d4f9720aba43,0x1df075f7df1c6⟩
 | 1=>⟨-0x3b71661e33d3,0x3b04ae067f00⟩
 | 2=>⟨0xff0e9622b9bc3317,0x100f60aee1d66921c⟩
 | 3=>⟨-0x1f1e5ca3e74539,0x1fe77330e79b74⟩
 | 4=>⟨-0x3fd1195c3f4d4,0x3f49333e9d455⟩
 | 5=>⟨-0x44862203b8e97c,0x12eee9c8f8a108b⟩
 | _=>⟨-0x70f23cafda16b,0x2595382d10d58e⟩
theorem t0_verified : guard true (interval 320 480 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 5 320 480) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 5 320 480).lo ∧ 100*(frac 5 320 480).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B02
