import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B10
namespace SphericalDesigns.Mask.Sample.B10
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b100
 | 1=>b101
 | 2=>b102
 | 3=>b103
 | 4=>b104
 | 5=>b105
 | _=>b106
theorem fromOriginal (g:Nat)(hg:g<7):checked 21 g (bs g)=true:=by
 interval_cases g
 · exact b100_check
 · exact b101_check
 · exact b102_check
 · exact b103_check
 · exact b104_check
 · exact b105_check
 · exact b106_check
def t0 : Nat→ZBox
 | 0=>⟨0xecb780037cc5fa05,0x15d11b7ee22bf35e4⟩
 | 1=>⟨0xf28c8eaeb81e202,0x167fa53ff92bb25d⟩
 | 2=>⟨0xfbc2f382b2965be7,0x103e97778250a669e⟩
 | 3=>⟨0x4a205f93758cf1f44,0x6436f112edbc37bb9⟩
 | 4=>⟨0x4c09ea8d949b3a2e,0x6748e51a1a0d0e75⟩
 | 5=>⟨0x12572ea7218305549c,0x1710f75f6a9eee0639⟩
 | _=>⟨0xef2464ecd51b4964,0x19af2027b206aac39⟩
theorem t0_verified : guard true (interval 1600 1760 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 21 1600 1760) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 21 1600 1760).lo ∧ 100*(frac 21 1600 1760).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B10
