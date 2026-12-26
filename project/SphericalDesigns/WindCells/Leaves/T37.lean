import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B37
namespace SphericalDesigns.Mask.Sample.B37
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b370
 | 1=>b371
 | 2=>b372
 | 3=>b373
 | 4=>b374
 | 5=>b375
 | _=>b376
theorem fromOriginal (g:Nat)(hg:g<7):checked 75 g (bs g)=true:=by
 interval_cases g
 · exact b370_check
 · exact b371_check
 · exact b372_check
 · exact b373_check
 · exact b374_check
 · exact b375_check
 · exact b376_check
def t0 : Nat→ZBox
 | 0=>⟨0xecde00c6793a416c,0xef893336052c9c0c⟩
 | 1=>⟨0xb0f201a5984debc9,0xb21c60d6bf889d86⟩
 | 2=>⟨-0x34fa9d9a66f609,-0x181c31d180714f⟩
 | 3=>⟨0x13d7a25ce1f08a23d,0x1442cf5656b45763f⟩
 | 4=>⟨0xeeb991f1127356f2,0xef78410bbfe0f570⟩
 | 5=>⟨-0x1746a31cdf8fd3b25,-0x17279971c5a8df2b4⟩
 | _=>⟨0xa1d2a427b0cfd2d9,0xa2942f73a33f65f8⟩
theorem t0_verified : guard false (interval 5920 5960 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 75 5920 5960) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 75 5920 5960).lo ∧ 100*(frac 75 5920 5960).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xeb02e97f4bd56fe0,0xedaec3b312dadaa7⟩
 | 1=>⟨0xb1c125c823d14481,0xb2ebfb38ed4ec017⟩
 | 2=>⟨-0x3d3d0d8d49d96d,-0x2f1e117152f4bb⟩
 | 3=>⟨0x138e080b572c829eb,0x13f830817aa3d39c0⟩
 | 4=>⟨0xee35aeda347c182d,0xeef3b2f78ada215c⟩
 | 5=>⟨-0x1731eed26c7a34586,-0x1713c1a3b012edf36⟩
 | _=>⟨0xa16be5db69633ef7,0xa21e055c6f35b28e⟩
theorem t1_verified : guard false (interval 5960 6000 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 75 5960 6000) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 75 5960 6000).lo ∧ 100*(frac 75 5960 6000).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xe92885bcf5d87702,0xebd5fd06043959d5⟩
 | 1=>⟨0xb28fbac5c9a0b567,0xb3bb5c930a7c00a6⟩
 | 2=>⟨-0x39763e20e5cc74,-0x262dbeb86732d1⟩
 | 3=>⟨0x1344eaa43c1b79db0,0x13aeb389fbf2d1fe5⟩
 | 4=>⟨0xedb23d310a5dd749,0xee7043d9fd6e98c5⟩
 | 5=>⟨-0x171ce903a62f2e688,-0x16ffb2c4b6e891ec0⟩
 | _=>⟨0xa0d0e549ec87bccb,0xa1a8a3228cc519d1⟩
theorem t2_verified : guard false (interval 6000 6040 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 75 6000 6040) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 75 6000 6040).lo ∧ 100*(frac 75 6000 6040).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xe74f8fa1f3874350,0xe9ffb35502d9d13c⟩
 | 1=>⟨0xb35d34620b470951,0xb48a154985333943⟩
 | 2=>⟨-0x2fc8ae8a8fdcb3,-0x936282a405c8e⟩
 | 3=>⟨0x12fce0a33a04fc44e,0x1366ef75f06ec19c0⟩
 | 4=>⟨0xed2f80b265478559,0xedee5335cae03891⟩
 | 5=>⟨-0x170bef521f7b2597a,-0x16edeed047dc715dd⟩
 | _=>⟨0x9fea76fcd552d327,0xa11f0a76fc93c6ea⟩
theorem t3_verified : guard false (interval 6040 6080 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 75 6040 6080) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 75 6040 6080).lo ∧ 100*(frac 75 6040 6080).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B37
