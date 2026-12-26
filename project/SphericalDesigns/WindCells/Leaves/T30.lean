import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B30
namespace SphericalDesigns.Mask.Sample.B30
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b300
 | 1=>b301
 | 2=>b302
 | 3=>b303
 | 4=>b304
 | 5=>b305
 | _=>b306
theorem fromOriginal (g:Nat)(hg:g<7):checked 61 g (bs g)=true:=by
 interval_cases g
 · exact b300_check
 · exact b301_check
 · exact b302_check
 · exact b303_check
 · exact b304_check
 · exact b305_check
 · exact b306_check
def t0 : Nat→ZBox
 | 0=>⟨0x123378da3e69aa4e9,0x125e54f1fac7d0f42⟩
 | 1=>⟨0x97a33747998e702f,0x98efa7b7d3453abd⟩
 | 2=>⟨0x2dc1e1a5854ae1,0x61ecc7fc68bdcc⟩
 | 3=>⟨0x1e0c7484cfc0dc222,0x1ea69ac4062b56f73⟩
 | 4=>⟨0xfc7abf71cc3f59dc,0xfd0ceea658bb304e⟩
 | 5=>⟨-0x1a194206efbc4a09f,-0x19de1d685c192faab⟩
 | _=>⟨0xc7fe16c71dd2eb18,0xcb5d9d7f8ffb9ac8⟩
theorem t0_verified : guard false (interval 4800 4840 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 61 4800 4840) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 61 4800 4840).lo ∧ 100*(frac 61 4800 4840).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x12125ba72b7abcc77,0x123d1d04a4c9669db⟩
 | 1=>⟨0x98a527d7f0d9ab96,0x99ef1fb087f2793a⟩
 | 2=>⟨0x136644376d437d,0x44a5c343797980⟩
 | 3=>⟨0x1d96eb7c5748022ba,0x1e2ee295485cf6fc6⟩
 | 4=>⟨0xfc0bf8936c2eaa64,0xfc9e8bfc872381ff⟩
 | 5=>⟨-0x19f0395f7ede84e93,-0x19b52c722c3f13952⟩
 | _=>⟨0xc5d9e51a54575479,0xc8b462c4ae25b981⟩
theorem t1_verified : guard false (interval 4840 4880 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 61 4840 4880) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 61 4840 4880).lo ∧ 100*(frac 61 4840 4880).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x11f156a1ae69df1bd,0x121c1b3a1fe90d606⟩
 | 1=>⟨0x99a3f6c07d88f4b8,0x9aed62ebcf4255e2⟩
 | 2=>⟨-0x15f1db2b30e520,0x1f0e9c42ed939d⟩
 | 3=>⟨0x1d226848c257c57fc,0x1db97556ca1147e2d⟩
 | 4=>⟨0xfb990970b8031fd4,0xfc2d9d8ecb056fa8⟩
 | 5=>⟨-0x19c2f2b5782c122e2,-0x19852bb17cbc9a02b⟩
 | _=>⟨0xc3e51255335b113e,0xc6783e63fb075208⟩
theorem t2_verified : guard false (interval 4880 4920 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 61 4880 4920) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 61 4880 4920).lo ∧ 100*(frac 61 4880 4920).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x11d08ca53853f66be,0x11fb766f0562f06c8⟩
 | 1=>⟨0x9a9ee6133016ffdb,0x9be98a7fd735c6f5⟩
 | 2=>⟨-0x3db1b8a97b2f05,-0x50cb59415a125⟩
 | 3=>⟨0x1cb0258f83f0b5508,0x1d478ec3c2da9bf3a⟩
 | 4=>⟨0xfb2484ad0b173ee9,0xfbbbf60c7f5f8dc4⟩
 | 5=>⟨-0x19949de98bbf753a0,-0x1952c4d36ce612b42⟩
 | _=>⟨0xc25980efe273ac4a,0xc4eb9dd78aca1abd⟩
theorem t3_verified : guard false (interval 4920 4960 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 61 4920 4960) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 61 4920 4960).lo ∧ 100*(frac 61 4920 4960).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B30
