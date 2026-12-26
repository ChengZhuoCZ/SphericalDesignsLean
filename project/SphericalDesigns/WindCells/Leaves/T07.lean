import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B07
namespace SphericalDesigns.Mask.Sample.B07
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b070
 | 1=>b071
 | 2=>b072
 | 3=>b073
 | 4=>b074
 | 5=>b075
 | _=>b076
theorem fromOriginal (g:Nat)(hg:g<7):checked 15 g (bs g)=true:=by
 interval_cases g
 · exact b070_check
 · exact b071_check
 · exact b072_check
 · exact b073_check
 · exact b074_check
 · exact b075_check
 · exact b076_check
def t0 : Nat→ZBox
 | 0=>⟨0xa852148ddb0c5e4,0x3b9b46efcf1fe6e7⟩
 | 1=>⟨0x98f1a764f4d1ba,0x38ff5bb0dc3951f⟩
 | 2=>⟨0xfe9d208a99370c55,0x101a6c9099ec0b668⟩
 | 3=>⟨0x5f0a5e6ce0f02d29,0x17478586249d452c6⟩
 | 4=>⟨0x577308b8391284a,0x16442b5a23e6dab5⟩
 | 5=>⟨0x4462812ff248eaefe,0xb60ca43e807d1263f⟩
 | _=>⟨0x3b21b0078780c1e6,0xb2b4431ad43e4dc5⟩
theorem t0_verified : guard true (interval 1120 1280 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 15 1120 1280) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 15 1120 1280).lo ∧ 100*(frac 15 1120 1280).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B07
