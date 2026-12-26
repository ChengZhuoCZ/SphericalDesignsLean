import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B51
namespace SphericalDesigns.Mask.Sample.B51
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b510
 | 1=>b511
 | 2=>b512
 | 3=>b513
 | 4=>b514
 | 5=>b515
 | _=>b516
theorem fromOriginal (g:Nat)(hg:g<7):checked 103 g (bs g)=true:=by
 interval_cases g
 · exact b510_check
 · exact b511_check
 · exact b512_check
 · exact b513_check
 · exact b514_check
 · exact b515_check
 · exact b516_check
def t0 : Nat→ZBox
 | 0=>⟨0x8163ff18473ce3c9,0x846659ae62fa17da⟩
 | 1=>⟨0xd8727f24bf58cc2e,0xd9473c8f94693a78⟩
 | 2=>⟨-0x2a88a46de91445,-0x11d5f9b6027cb6⟩
 | 3=>⟨0x7e4c432150ae82ed,0x820cd0f25b0b3d3d⟩
 | 4=>⟨0xd411e82d896a5672,0xd4a25f27ccb9f158⟩
 | 5=>⟨-0x1c45728ac5401457b,-0x1bfbadc62f2e70ab4⟩
 | _=>⟨0x7cf2b02384f5710a,0x7dc20e978a512f69⟩
theorem t0_verified : guard false (interval 8160 8180 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 103 8160 8180) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 103 8160 8180).lo ∧ 100*(frac 103 8160 8180).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x804259079a220f54,0x83469b2ef5f3e982⟩
 | 1=>⟨0xd8c289fa308c246f,0xd9978e7fba174743⟩
 | 2=>⟨-0x2da35615442f9f,-0x1b36c01240aa6b⟩
 | 3=>⟨0x7ce2254360e6a0d0,0x80a2829e22339bf7⟩
 | 4=>⟨0xd3db82dc7ddf0566,0xd46bc5c42711d9c8⟩
 | 5=>⟨-0x1c56f42881edb6606,-0x1c1bdb36bbd4ff9af⟩
 | _=>⟨0x7ce76a360371494e,0x7dae6a8155646cba⟩
theorem t1_verified : guard false (interval 8180 8200 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 103 8180 8200) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 103 8180 8200).lo ∧ 100*(frac 103 8180 8200).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x7f1fbda2258487b6,0x8226264e5840bc6e⟩
 | 1=>⟨0xd912891b4f069059,0xd9e7cd275c9492f0⟩
 | 2=>⟨-0x2db26a1b48074d,-0x1e18f81824f003⟩
 | 3=>⟨0x7b78fe0bca4a2c05,0x7f392de74ace1bd9⟩
 | 4=>⟨0xd3a541c84b4aac0a,0xd435731ee1f733b1⟩
 | 5=>⟨-0x1c6632cbd23605a84,-0x1c349d257bcff06d4⟩
 | _=>⟨0x7cc93cb81095d8c6,0x7d8ca7a5efd309bb⟩
theorem t2_verified : guard false (interval 8200 8220 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 103 8200 8220) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 103 8200 8220).lo ∧ 100*(frac 103 8200 8220).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x7dfb8fc3589d3c5a,0x81052a23df934e20⟩
 | 1=>⟨0xd962725b3ffa8f47,0xda381f9aa9efca7d⟩
 | 2=>⟨-0x2b040d20a816a7,-0x17f16516cd405c⟩
 | 3=>⟨0x7a0fa9faf9cc5790,0x7dd0f66344689a3b⟩
 | 4=>⟨0xd36efb64f2680113,0xd3ff5c1b1f9af627⟩
 | 5=>⟨-0x1c7949f87e2b6cacb,-0x1c4434af0eee5b670⟩
 | _=>⟨0x7c7d552024df655b,0x7d59295074ce1d5d⟩
theorem t3_verified : guard false (interval 8220 8240 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 103 8220 8240) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 103 8220 8240).lo ∧ 100*(frac 103 8220 8240).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x7cd65458020c12cc,0x7fe37d823bdaa0bd⟩
 | 1=>⟨0xd9b239ba34b6cd0a,0xda884e9a2d288f6c⟩
 | 2=>⟨-0x251928da084672,-0xe25d8f3b0c4c9⟩
 | 3=>⟨0x78a738d9f76fd936,0x7c69eac2e353d8b0⟩
 | 4=>⟨0xd338cf56cd9976b2,0xd3c9739b42a6e9f1⟩
 | 5=>⟨-0x1c922c990271b55ca,-0x1c55c2703bfd9df8e⟩
 | _=>⟨0x7c179814d18b0412,0x7d0fdde51777f1d5⟩
theorem t4_verified : guard false (interval 8240 8260 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 103 8240 8260) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 103 8240 8260).lo ∧ 100*(frac 103 8240 8260).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x7baff18a0e9c9534,0x7ec11cb9acbf4c61⟩
 | 1=>⟨0xda01c522e836335b,0xdad8450833f1ce0d⟩
 | 2=>⟨-0x1cf8412e3c43ea,-0x2283d6b25a085⟩
 | 3=>⟨0x773fc56898cadde7,0x7b04381e7ec84cd0⟩
 | 4=>⟨0xd302b55c711b789d,0xd393b044f57776cc⟩
 | 5=>⟨-0x1cb31eb284e60346f,-0x1c6b9be3ee8738024⟩
 | _=>⟨0x7b9fd9708a6bed92,0x7cb660796ce4f1b0⟩
theorem t5_verified : guard false (interval 8260 8280 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 103 8260 8280) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 103 8260 8280).lo ∧ 100*(frac 103 8260 8280).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x7a880674e1567e7e,0x7d9ee00644dbd091⟩
 | 1=>⟨0xda50cb739a2c22ce,0xdb280a0e565e2c26⟩
 | 2=>⟨-0x16050033431cac,0xb787733baa20d⟩
 | 3=>⟨0x75d8c422b7ab9756,0x79a09acb406af783⟩
 | 4=>⟨0xd2cc901f7bc12704,0xd35e1347b92a0a50⟩
 | 5=>⟨-0x1cdee2d1e0f2ce2a3,-0x1c8067760ca5e6ef6⟩
 | _=>⟨0x7b18047561708838,0x7c635cc095aff908⟩
theorem t6_verified : guard false (interval 8280 8300 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 103 8280 8300) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 103 8280 8300).lo ∧ 100*(frac 103 8280 8300).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x795e1849eb32020e,0x7c7bb4f476ee54f3⟩
 | 1=>⟨0xda9f815df49af07c,0xdb778d55cfce6175⟩
 | 2=>⟨-0xe187ee6ff5504,0x19becac1d829b5⟩
 | 3=>⟨0x7471ec9e9ebe2032,0x783da32efef87d87⟩
 | 4=>⟨0xd2965fcc8c14f418,0xd328796f30657c94⟩
 | 5=>⟨-0x1d17d361102520393,-0x1c9ac86d86cd9ed21⟩
 | _=>⟨0x7a8629f4b90fe913,0x7c05dc598ce057c3⟩
theorem t7_verified : guard false (interval 8300 8320 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 103 8300 8320) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 103 8300 8320).lo ∧ 100*(frac 103 8300 8320).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B51
