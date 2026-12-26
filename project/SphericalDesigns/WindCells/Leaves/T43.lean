import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B43
namespace SphericalDesigns.Mask.Sample.B43
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b430
 | 1=>b431
 | 2=>b432
 | 3=>b433
 | 4=>b434
 | 5=>b435
 | _=>b436
theorem fromOriginal (g:Nat)(hg:g<7):checked 87 g (bs g)=true:=by
 interval_cases g
 · exact b430_check
 · exact b431_check
 · exact b432_check
 · exact b433_check
 · exact b434_check
 · exact b435_check
 · exact b436_check
def t0 : Nat→ZBox
 | 0=>⟨0xc094661df2dc69f3,0xc3889b5c8d87b425⟩
 | 1=>⟨0xc32df91ea7037ec9,0xc45091d6b9659349⟩
 | 2=>⟨-0x3cf604ca9bdcda,-0x2115809beb768c⟩
 | 3=>⟨0xde41d7b0505aebe5,0xe3c12ad21a3809ac⟩
 | 4=>⟨0xe2914d9c315a35fe,0xe3582be9cce4e6d3⟩
 | 5=>⟨-0x174140a73581c0a93,-0x1736e127f6368e17f⟩
 | _=>⟨0x8e5c9c201b850515,0x8f27cd1283584e67⟩
theorem t0_verified : guard false (interval 6880 6920 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 87 6880 6920) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 87 6880 6920).lo ∧ 100*(frac 87 6880 6920).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xbeb74ecc3f80c758,0xc1ae37dc4bb0e2cd⟩
 | 1=>⟨0xc3e4488398ddf02d,0xc5077608cca6ba29⟩
 | 2=>⟨-0x397fc563d5c3eb,-0x1df771cf3ca3b5⟩
 | 3=>⟨0xdad4725a68f7efb0,0xe04b59398ccde552⟩
 | 4=>⟨0xe214ee142b622c62,0xe2db11fb94be897a⟩
 | 5=>⟨-0x173ccb7658b2e571a,-0x173402208bfbf7d17⟩
 | _=>⟨0x8e16047221d5af03,0x8ee450a1bb83dbad⟩
theorem t1_verified : guard false (interval 6920 6960 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 87 6920 6960) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 87 6920 6960).lo ∧ 100*(frac 87 6920 6960).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xbcda5aff7a2f08e9,0xbfd435994079fd10⟩
 | 1=>⟨0xc49a373833c98f35,0xc5be2cec7fd62766⟩
 | 2=>⟨-0x29f5f4de4e8cf4,-0x5806659ccb1a2⟩
 | 3=>⟨0xd76ba43d3c71dc4d,0xdce022265725fa49⟩
 | 4=>⟨0xe198f56990656d32,0xe25f2f71f9e02ab0⟩
 | 5=>⟨-0x1736f0d33c152d1e7,-0x17301141efc73c3e7⟩
 | _=>⟨0x8d60ff8ffb3e5f76,0x8e6f5b67bd3b92de⟩
theorem t2_verified : guard false (interval 6960 7000 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 87 6960 7000) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 87 6960 7000).lo ∧ 100*(frac 87 6960 7000).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xbafd4e1f9c7f86f8,0xbdfaaf148a1088e2⟩
 | 1=>⟨0xc54ef9054fd26434,0xc6742dbe98a55353⟩
 | 2=>⟨-0x171858e2ef1440,0x19a8880fffe427⟩
 | 3=>⟨0xd40cb6a68c030aa7,0xd98508a7b4b53fac⟩
 | 4=>⟨0xe11d6e2102b89cb7,0xe1e4853f8e42f1e3⟩
 | 5=>⟨-0x173eb3e8c3d00e8f0,-0x17304a64977991ce4⟩
 | _=>⟨0x8c5a348eddca836b,0x8dd9497af82f33b3⟩
theorem t3_verified : guard false (interval 7000 7040 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 87 7000 7040) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 87 7000 7040).lo ∧ 100*(frac 87 7000 7040).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B43
