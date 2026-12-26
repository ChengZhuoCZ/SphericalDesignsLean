import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B00
namespace SphericalDesigns.Mask.Sample.B00
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b000
 | 1=>b001
 | 2=>b002
 | 3=>b003
 | 4=>b004
 | 5=>b005
 | _=>b006
theorem fromOriginal (g:Nat)(hg:g<7):checked 1 g (bs g)=true:=by
 interval_cases g
 · exact b000_check
 · exact b001_check
 · exact b002_check
 · exact b003_check
 · exact b004_check
 · exact b005_check
 · exact b006_check
def t0 : Nat→ZBox
 | 0=>⟨-0x28542af08889,0xd3fa605ccaa6⟩
 | 1=>⟨-0x6eccf27e3ea,0x275c6d4e86fd⟩
 | 2=>⟨0xfe917a4ae20d8925,0x10076474c911700d4⟩
 | 3=>⟨0x58fb4f9ec3f61,0x3d7d37e45d939c⟩
 | 4=>⟨0x112bd9dfd3a6d,0xb98dc291a78fc⟩
 | 5=>⟨-0x41064ef1e8486a,0x5f48e9470eac0d⟩
 | _=>⟨-0xbc32597d09e15,0x1165c96c4495d8⟩
theorem t0_verified : guard true (interval 0 160 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 1 0 160) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 1 0 160).lo ∧ 100*(frac 1 0 160).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B00
