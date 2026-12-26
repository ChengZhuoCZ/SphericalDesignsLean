import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B13
namespace SphericalDesigns.Mask.Sample.B13
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b130
 | 1=>b131
 | 2=>b132
 | 3=>b133
 | 4=>b134
 | 5=>b135
 | _=>b136
theorem fromOriginal (g:Nat)(hg:g<7):checked 27 g (bs g)=true:=by
 interval_cases g
 · exact b130_check
 · exact b131_check
 · exact b132_check
 · exact b133_check
 · exact b134_check
 · exact b135_check
 · exact b136_check
def t0 : Nat→ZBox
 | 0=>⟨0x1caab917857414999,0x1d95324d4c608dfb6⟩
 | 1=>⟨0x17b68f4a96baa211,0x1cde6c1c1f759558⟩
 | 2=>⟨0x60f6e598fa6ef08c,0xcaaa463aa936375d⟩
 | 3=>⟨0x68225bc65c674b1f7,0x6f9af9175769df9fe⟩
 | 4=>⟨0x5baeba09d47d15ff,0x6710c326bb51f01a⟩
 | 5=>⟨-0xfd04bb8c83273273,0x42fd0b3d2416d8454⟩
 | _=>⟨-0x12662a18d3b6f834,0x16193b89e788d987f⟩
theorem t0_verified : guard true (interval 2080 2240 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 27 2080 2240) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 27 2080 2240).lo ∧ 100*(frac 27 2080 2240).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B13
