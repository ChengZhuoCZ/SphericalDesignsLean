import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B11
namespace SphericalDesigns.Mask.Sample.B11
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b110
 | 1=>b111
 | 2=>b112
 | 3=>b113
 | 4=>b114
 | 5=>b115
 | _=>b116
theorem fromOriginal (g:Nat)(hg:g<7):checked 23 g (bs g)=true:=by
 interval_cases g
 · exact b110_check
 · exact b111_check
 · exact b112_check
 · exact b113_check
 · exact b114_check
 · exact b115_check
 · exact b116_check
def t0 : Nat→ZBox
 | 0=>⟨0x1563061757103d7f1,0x1aef51cdf12f23cfa⟩
 | 1=>⟨0x15a68058393b8684,0x19b0b81758fd5771⟩
 | 2=>⟨0xfacaa2d3a4c4751f,0x10b34287dd2ee5098⟩
 | 3=>⟨0x61667d7ee6157f18c,0x70b19c7c3dc66ac31⟩
 | 4=>⟨0x627b84a00db72c07,0x6b58bea93661779c⟩
 | 5=>⟨0xafa5f81c3f83e83e5,0x134c614940eca86d28⟩
 | _=>⟨0x1d2e4e7e0e9a5a15,0x10454cd75e8830cca⟩
theorem t0_verified : guard true (interval 1760 1920 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 23 1760 1920) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 23 1760 1920).lo ∧ 100*(frac 23 1760 1920).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B11
