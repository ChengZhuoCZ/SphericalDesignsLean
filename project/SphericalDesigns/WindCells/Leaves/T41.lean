import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B41
namespace SphericalDesigns.Mask.Sample.B41
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b410
 | 1=>b411
 | 2=>b412
 | 3=>b413
 | 4=>b414
 | 5=>b415
 | _=>b416
theorem fromOriginal (g:Nat)(hg:g<7):checked 83 g (bs g)=true:=by
 interval_cases g
 · exact b410_check
 · exact b411_check
 · exact b412_check
 · exact b413_check
 · exact b414_check
 · exact b415_check
 · exact b416_check
def t0 : Nat→ZBox
 | 0=>⟨0xcf661844f9050888,0xd2359d19c8729e6b⟩
 | 1=>⟨0xbd5fd00084c26cdd,0xbe852f38d9f69032⟩
 | 2=>⟨-0x182820a04f379e,0x186aa3a39aa1b0⟩
 | 3=>⟨0xfafcbebed869efb5,0x100c4ae6cd8837a40⟩
 | 4=>⟨0xe68eeb1ef58d1c04,0xe7534ddb118694f0⟩
 | 5=>⟨-0x16dc2a7ab9fe7cf8f,-0x16c8634f512e2c7b2⟩
 | _=>⟨0x941f4b594a46f8ed,0x962da53e52ae40b8⟩
theorem t0_verified : guard false (interval 6560 6600 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 83 6560 6600) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 83 6560 6600).lo ∧ 100*(frac 83 6560 6600).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xcd90e605e12834ab,0xd06364a431adaeb2⟩
 | 1=>⟨0xbe1e9c8d9ad61403,0xbf430f8b519053b3⟩
 | 2=>⟨0x81c5a5af3a0e4,0x2bcc733fcabf6d⟩
 | 3=>⟨0xf741e7b5a63ed534,0xfd01024d783a1da2⟩
 | 4=>⟨0xe60f07f6b778e2e4,0xe6d43c575b001f5e⟩
 | 5=>⟨-0x16e1ce7a1c841bbc2,-0x16ccf60ddf686fdec⟩
 | _=>⟨0x92f7062b433f0450,0x94fb734b104fba81⟩
theorem t1_verified : guard false (interval 6600 6640 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 83 6600 6640) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 83 6600 6640).lo ∧ 100*(frac 83 6600 6640).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xcbba0e0ed7f6ed7f,0xce90a255a74596c2⟩
 | 1=>⟨0xbedbd831db694f02,0xc000416d14eaeb1c⟩
 | 2=>⟨0x20c6770b7f8aac,0x3b9594e2fb9ea9⟩
 | 3=>⟨0xf38bb50632c80e1c,0xf948c9bccc09a0a6⟩
 | 4=>⟨0xe58e6d04965d33eb,0xe654da6690655a07⟩
 | 5=>⟨-0x16f43521dfa386da2,-0x16d9641de2a936696⟩
 | _=>⟨0x919ebf6bdfcb2fed,0x93af7b97c21b20f4⟩
theorem t2_verified : guard false (interval 6640 6680 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 83 6640 6680) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 83 6640 6680).lo ∧ 100*(frac 83 6640 6680).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xc9e17f96ad8e4e4d,0xccbd56b1709dc00e⟩
 | 1=>⟨0xbf967ac5fb40ece8,0xc0bbd46a144a1169⟩
 | 2=>⟨0x22ebc591451651,0x3eb2e45a307638⟩
 | 3=>⟨0xefdf1f4a89da63cc,0xf5a0a6d122bf6b34⟩
 | 4=>⟨0xe50d6094db6fff65,0xe5d547cf6636664a⟩
 | 5=>⟨-0x170c92389e4ae7a38,-0x16e87e2a0ab915fa7⟩
 | _=>⟨0x9059a284077e74a7,0x92742071c8112947⟩
theorem t3_verified : guard false (interval 6680 6720 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 83 6680 6720) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 83 6680 6720).lo ∧ 100*(frac 83 6680 6720).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B41
