import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B34
namespace SphericalDesigns.Mask.Sample.B34
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b340
 | 1=>b341
 | 2=>b342
 | 3=>b343
 | 4=>b344
 | 5=>b345
 | _=>b346
theorem fromOriginal (g:Nat)(hg:g<7):checked 69 g (bs g)=true:=by
 interval_cases g
 · exact b340_check
 · exact b341_check
 · exact b342_check
 · exact b343_check
 · exact b344_check
 · exact b345_check
 · exact b346_check
def t0 : Nat→ZBox
 | 0=>⟨0x10375d09c8475d23d,0x1061606036504f999⟩
 | 1=>⟨0xa6c3906158babffc,0xa7f8471522f7e74c⟩
 | 2=>⟨-0x3b61570528fca6,-0x1bf25a11a6d751⟩
 | 3=>⟨0x17a43a0f7d768e6cc,0x181f1d22bdbcf99fa⟩
 | 4=>⟨0xf4e199921c444d06,0xf59347c503404d3d⟩
 | 5=>⟨-0x180fab06b2d6aac00,-0x17e101e78c8405ff4⟩
 | _=>⟨0xaf9d09c5932ef670,0xb0aa8d402f6f873b⟩
theorem t0_verified : guard false (interval 5440 5480 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 69 5440 5480) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 69 5440 5480).lo ∧ 100*(frac 69 5440 5480).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x1018c5a86e105953b,0x1042bf669be1afae2⟩
 | 1=>⟨0xa7a48b3203d4254e,0xa8d963913de430ac⟩
 | 2=>⟨-0x43a8cd3702a95b,-0x356fa49b909567⟩
 | 3=>⟨0x174bdf071d198f2c8,0x17c5538aae47e6cac⟩
 | 4=>⟨0xf4604cb2cac05592,0xf511c165cb0076b5⟩
 | 5=>⟨-0x17edef4c7d9751d45,-0x17c2628c87f8d6f92⟩
 | _=>⟨0xaefb6f5d4f22e9ab,0xafebf39fc41c6728⟩
theorem t1_verified : guard false (interval 5480 5520 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 69 5480 5520) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 69 5480 5520).lo ∧ 100*(frac 69 5480 5520).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xffa3f753caba6fe4,0x1024485696332853c⟩
 | 1=>⟨0xa884aba278485164,0xa9ba266919f51255⟩
 | 2=>⟨-0x40c785496a66c7,-0x2ecab07d01aeb6⟩
 | 3=>⟨0x16f42d705942dab7c,0x176d13843a2880a82⟩
 | 4=>⟨0xf3df494d9b1db28c,0xf490f4d1ae8b0f1b⟩
 | 5=>⟨-0x17ce0540da4281617,-0x17a4a2aa0fd200c5d⟩
 | _=>⟨0xae3139760c3184b9,0xaf41c04ebd0de17a⟩
theorem t2_verified : guard false (interval 5520 5560 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 69 5520 5560) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 69 5520 5560).lo ∧ 100*(frac 69 5520 5560).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xfdbdb2a6da3b686e,0x10060c5d918ce3aff⟩
 | 1=>⟨0xa9634c0332f68e13,0xaa99ffcaa073c047⟩
 | 2=>⟨-0x375149d3d5f484,-0x109953b8f49028⟩
 | 3=>⟨0x169debcfb4a31faec,0x171721d5c8190383c⟩
 | 4=>⟨0xf35ea70d587f2d1b,0xf4111da5b4d31aff⟩
 | 5=>⟨-0x17b4ac36c18fa86ef,-0x178ad3ae03de30d18⟩
 | _=>⟨0xad1ee2fbab64d525,0xae85e603574d249c⟩
theorem t3_verified : guard false (interval 5560 5600 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 69 5560 5600) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 69 5560 5600).lo ∧ 100*(frac 69 5560 5600).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B34
