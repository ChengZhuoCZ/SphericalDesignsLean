import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B14
namespace SphericalDesigns.Mask.Sample.B14
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b140
 | 1=>b141
 | 2=>b142
 | 3=>b143
 | 4=>b144
 | 5=>b145
 | _=>b146
theorem fromOriginal (g:Nat)(hg:g<7):checked 29 g (bs g)=true:=by
 interval_cases g
 · exact b140_check
 · exact b141_check
 · exact b142_check
 · exact b143_check
 · exact b144_check
 · exact b145_check
 · exact b146_check
def t0 : Nat→ZBox
 | 0=>⟨0x1ccf0a023969c2f2b,0x1d680766fc5bb6b52⟩
 | 1=>⟨0x1ad20b06efc132b2,0x274dd3df9e5879e3⟩
 | 2=>⟨0xa6ac54753098df2,0x67bf9112f8f8f861⟩
 | 3=>⟨0x5ff6376cec94a39b3,0x68c7ac56251d2334c⟩
 | 4=>⟨0x60e6a873fb717783,0x831d4f5796482b0c⟩
 | 5=>⟨-0x2769f3cd57d6a4789,-0x2163f536a57b5aec⟩
 | _=>⟨0x13d14c93241641d5e,0x2cebdb7962cdd3a2f⟩
theorem t0_verified : guard true (interval 2240 2400 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 29 2240 2400) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 29 2240 2400).lo ∧ 100*(frac 29 2240 2400).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B14
