import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B45
namespace SphericalDesigns.Mask.Sample.B45
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b450
 | 1=>b451
 | 2=>b452
 | 3=>b453
 | 4=>b454
 | 5=>b455
 | _=>b456
theorem fromOriginal (g:Nat)(hg:g<7):checked 91 g (bs g)=true:=by
 interval_cases g
 · exact b450_check
 · exact b451_check
 · exact b452_check
 · exact b453_check
 · exact b454_check
 · exact b455_check
 · exact b456_check
def t0 : Nat→ZBox
 | 0=>⟨0xb1896565ef67c3de,0xb4b11520783c8796⟩
 | 1=>⟨0xc8c89d6acb18134d,0xc9e7cf6c3af7b942⟩
 | 2=>⟨-0x4863e1f768662,0x2b0df549138fb1⟩
 | 3=>⟨0xc3d4b2d9094afb23,0xc91c37fdd80465b4⟩
 | 4=>⟨0xdeb407e201ece776,0xdf7ec4f6db84318a⟩
 | 5=>⟨-0x17e4fd8fdb8544925,-0x17a13d8db952334ec⟩
 | _=>⟨0x880ea44b54165af8,0x88f43149b502b71c⟩
theorem t0_verified : guard false (interval 7200 7240 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 91 7200 7240) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 91 7200 7240).lo ∧ 100*(frac 91 7200 7240).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xaf9ebf00f2b5c8e5,0xb2ca2f3ebd1c4a87⟩
 | 1=>⟨0xc976d3a2f87b9434,0xca968717eb79994e⟩
 | 2=>⟨-0x1b43ab7e8f465c,0xf67ab3f8c837f⟩
 | 3=>⟨0xc0a3182cf2ae2aaf,0xc5e78f2620dffc19⟩
 | 4=>⟨0xde3986d106646351,0xdf03ae8e09261f1f⟩
 | 5=>⟨-0x180243697360c90d4,-0x17cce30889873aad6⟩
 | _=>⟨0x87d41fb9da427f83,0x884d07ae26756fbf⟩
theorem t1_verified : guard false (interval 7240 7280 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 91 7240 7280) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 91 7240 7280).lo ∧ 100*(frac 91 7240 7280).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xadb069141cbe985f,0xb0e107d25ea20016⟩
 | 1=>⟨0xca246ddd761e7857,0xcb451d0cc1caf982⟩
 | 2=>⟨-0x30e332084d3295,-0xb6683c62529fd⟩
 | 3=>⟨0xbd74436ee677a6de,0xc2b9056d3733bc99⟩
 | 4=>⟨0xddbf75dc2971371a,0xde898c568af56d99⟩
 | 5=>⟨-0x181b3b2edd0c0f6f0,-0x17eeef385d8fd9274⟩
 | _=>⟨0x87b28e0b79316c3d,0x87fa35bf6944ffc3⟩
theorem t2_verified : guard false (interval 7280 7320 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 91 7280 7320) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 91 7280 7320).lo ∧ 100*(frac 91 7280 7320).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xabc0bdc509ebc70c,0xaef734b52add38cc⟩
 | 1=>⟨0xcad1a90a7b390336,0xcbf3a0cca3040c30⟩
 | 2=>⟨-0x3e05154cc7eb39,-0x17f6e75b83f5b0⟩
 | 3=>⟨0xba4c745b77017c5c,0xbf95846223c538bd⟩
 | 4=>⟨0xdd4691e2d9d2f778,0xde11485d89f586ed⟩
 | 5=>⟨-0x1829b6066522b8acf,-0x17ff58c5e79880546⟩
 | _=>⟨0x879857197b49d6cd,0x87e9b67a45e52e5f⟩
theorem t3_verified : guard false (interval 7320 7360 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 91 7320 7360) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 91 7320 7360).lo ∧ 100*(frac 91 7320 7360).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B45
