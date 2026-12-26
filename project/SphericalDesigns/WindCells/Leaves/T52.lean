import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B52
namespace SphericalDesigns.Mask.Sample.B52
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b520
 | 1=>b521
 | 2=>b522
 | 3=>b523
 | 4=>b524
 | 5=>b525
 | _=>b526
theorem fromOriginal (g:Nat)(hg:g<7):checked 105 g (bs g)=true:=by
 interval_cases g
 · exact b520_check
 · exact b521_check
 · exact b522_check
 · exact b523_check
 · exact b524_check
 · exact b525_check
 · exact b526_check
def t0 : Nat→ZBox
 | 0=>⟨0x78281673afc87327,0x7b6b7aac7de43de8⟩
 | 1=>⟨0xdaef1608ff7f83f0,0xdbc47c1eba71e913⟩
 | 2=>⟨-0x7ff81e6ea47b7,0x1a115f5ee2651d⟩
 | 3=>⟨0x730ab31167aeac3e,0x76df6a1fffbbcfd3⟩
 | 4=>⟨0xd2604ba5cba50a93,0xd2f313d8a326a092⟩
 | 5=>⟨-0x1d79b87acfaf67957,-0x1c745d7d2f937908f⟩
 | _=>⟨0x7a3fa3a95092473d,0x7bc167b0a86a6ef5⟩
theorem t0_verified : guard false (interval 8320 8340 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 105 8320 8340) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 105 8320 8340).lo ∧ 100*(frac 105 8320 8340).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x76fd792957062718,0x7a4207a001027979⟩
 | 1=>⟨0xdb3dc35baa7188b1,0xdc12ef87c7b69fd8⟩
 | 2=>⟨0x5e02af770a3d3,0x1f282104d7a983⟩
 | 3=>⟨0x71a4974301945be0,0x757afe99bec25724⟩
 | 4=>⟨0xd22a312e83f3f152,0xd2bd3b4fa7c842dc⟩
 | 5=>⟨-0x1db2fe5a1d2608d8e,-0x1cb5caa667542a302⟩
 | _=>⟨0x79e5e65db5afe45f,0x7b2f2295bb75aef7⟩
theorem t1_verified : guard false (interval 8340 8360 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 105 8340 8360) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 105 8340 8360).lo ∧ 100*(frac 105 8340 8360).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x75cfe3ffb2ebd5f2,0x791639baee187793⟩
 | 1=>⟨0xdb8c19171e6cc811,0xdc612c0472598b1e⟩
 | 2=>⟨0x118ee696dc5da2,0x21fefb03e6afe2⟩
 | 3=>⟨0x703d5a720e5bcbf9,0x7416079eda7fb952⟩
 | 4=>⟨0xd1f416bdce28fe0b,0xd2876120458ebda2⟩
 | 5=>⟨-0x1df98fdcfc045f808,-0x1d0150b7baf54742d⟩
 | _=>⟨0x7998848ed76ad900,0x7aa858d84e385cc9⟩
theorem t2_verified : guard false (interval 8360 8380 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 105 8360 8380) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 105 8360 8380).lo ∧ 100*(frac 105 8360 8380).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x749a8fde9562b7cb,0x77e7cb2d3cca3da4⟩
 | 1=>⟨0xdbda1f01af53034e,0xdcaf74b400f3c714⟩
 | 2=>⟨0x1a4a7b04ce20e5,0x25d2f8e403714c⟩
 | 3=>⟨0x6ed27d4914de416a,0x72b041647355bac7⟩
 | 4=>⟨0xd1bde99d5b1f5193,0xd2518b3627a7966c⟩
 | 5=>⟨-0x1e5622beafcf375d4,-0x1d538a14aaf20ae34⟩
 | _=>⟨0x7943191c819e07fc,0x7a33685549bde40f⟩
theorem t3_verified : guard false (interval 8380 8400 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 105 8380 8400) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 105 8380 8400).lo ∧ 100*(frac 105 8380 8400).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x7360a58e41c322f1,0x76b5cb57aed8ad98⟩
 | 1=>⟨0xdc27e1079d69aaf4,0xdcfd8fd5720869dc⟩
 | 2=>⟨0x1e16167f032d90,0x26e9b2b9e6eccd⟩
 | 3=>⟨0x6d6551f956378d4a,0x7148ccee00fb0bf2⟩
 | 4=>⟨0xd187d03780875f3b,0xd21bc1b2e7793aa9⟩
 | 5=>⟨-0x1ebb4b6dbff761fd2,-0x1daec683599f3e122⟩
 | _=>⟨0x790023b424e749c1,0x79d2067b26e42863⟩
theorem t4_verified : guard false (interval 8400 8420 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 105 8400 8420) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 105 8400 8420).lo ∧ 100*(frac 105 8400 8420).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x7222a5082243305b,0x75809076a7be3eb9⟩
 | 1=>⟨0xdc75651c542037a4,0xdd4b83c47cf3530b⟩
 | 2=>⟨0x1705f703519bd2,0x2494812233741c⟩
 | 3=>⟨0x6bf60421487d4afe,0x6fdfb476afd7abcb⟩
 | 4=>⟨0xd151db3daac0256e,0xd1e6188b16ab8804⟩
 | 5=>⟨-0x1f23cadc5eaa0568e,-0x1e0f6257f7674259d⟩
 | _=>⟨0x78d53b3ed9de4c9e,0x798b6b008c4e0495⟩
theorem t5_verified : guard false (interval 8420 8440 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 105 8420 8440) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 105 8420 8440).lo ∧ 100*(frac 105 8420 8440).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x70e080c137811733,0x744c3304fd0061d5⟩
 | 1=>⟨0xdcc295b3b0eb722a,0xdd99765873e9f122⟩
 | 2=>⟨0xd056d234c6ca5,0x216ae10aee4fe5⟩
 | 3=>⟨0x6a848aea6030def9,0x6e77144e3eb5ee0b⟩
 | 4=>⟨0xd11c02d0f07fa261,0xd1b0cd3b8869c5c6⟩
 | 5=>⟨-0x1f8cb632b2a7c3528,-0x1e6aec8b4b6b69d13⟩
 | _=>⟨0x78bd14eac38c24e6,0x7978df124b76e6b0⟩
theorem t6_verified : guard false (interval 8440 8460 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 105 8440 8460) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 105 8440 8460).lo ∧ 100*(frac 105 8440 8460).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x6f9a53d86582a935,0x731428f7d648410b⟩
 | 1=>⟨0xdd0fb6b4f49424d4,0xdde769a5c1b1bd7f⟩
 | 2=>⟨0xd775f19a8a0,0x1dfd9fa0467660⟩
 | 3=>⟨0x691103e2d35f8e46,0x6d0cacbb89a037ea⟩
 | 4=>⟨0xd0e65c8bb0ddcb6f,0xd17bc30a0fc10965⟩
 | 5=>⟨-0x1ff24424b4d9b07f4,-0x1ec536cbc2b6dbfdd⟩
 | _=>⟨0x78b30cf0617f3809,0x797a76d497ca0eda⟩
theorem t7_verified : guard false (interval 8460 8480 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 105 8460 8480) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 105 8460 8480).lo ∧ 100*(frac 105 8460 8480).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B52
