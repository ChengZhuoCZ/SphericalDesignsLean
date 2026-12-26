import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B32
namespace SphericalDesigns.Mask.Sample.B32
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b320
 | 1=>b321
 | 2=>b322
 | 3=>b323
 | 4=>b324
 | 5=>b325
 | _=>b326
theorem fromOriginal (g:Nat)(hg:g<7):checked 65 g (bs g)=true:=by
 interval_cases g
 · exact b320_check
 · exact b321_check
 · exact b322_check
 · exact b323_check
 · exact b324_check
 · exact b325_check
 · exact b326_check
def t0 : Nat→ZBox
 | 0=>⟨0x1130e60b5a5919b1b,0x115adbf47050c99d7⟩
 | 1=>⟨0x9f7455bbb97e0d7a,0xa0b70ca7919e84b5⟩
 | 2=>⟨-0x2a43ea55756093,0xf27ef3f3d5cc6⟩
 | 3=>⟨0x1a9e732421a5444b1,0x1b26dbb30fec98a38⟩
 | 4=>⟨0xf8d9867983775a79,0xf97ad6a064ca6b98⟩
 | 5=>⟨-0x18c34161b7b0de88a,-0x18a26c1712a0d6a8e⟩
 | _=>⟨0xbc5547773cd6be15,0xbf2e9ba491ab223d⟩
theorem t0_verified : guard false (interval 5120 5160 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 65 5120 5160) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 65 5120 5160).lo ∧ 100*(frac 65 5120 5160).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x111153423f1fd52cd,0x113b4f6695717469e⟩
 | 1=>⟨0xa06726470d1aaa3f,0xa1a7ec0f07839251⟩
 | 2=>⟨-0x73e05720c35c,0x2e5dc9dbe4d6d6⟩
 | 3=>⟨0x1a3947a8b7800137d,0x1ac0113cff01b1b42⟩
 | 4=>⟨0xf861c88e8e09dbac,0xf903c1fff9a358aa⟩
 | 5=>⟨-0x18a9abef036303050,-0x188eb7709001e80a0⟩
 | _=>⟨0xba7ab52e2495c914,0xbd4dc6e9d7b822d8⟩
theorem t1_verified : guard false (interval 5160 5200 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 65 5160 5200) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 65 5160 5200).lo ∧ 100*(frac 65 5160 5200).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x10f1cb5e95a60a8be,0x111be0234cea91ed6⟩
 | 1=>⟨0xa1577aa363e26eec,0xa297b17580bd1ff2⟩
 | 2=>⟨0x238f7db6122698,0x4ae32650a94b08⟩
 | 3=>⟨0x19d4dddda1a25789c,0x1a5b087327ad7d101⟩
 | 4=>⟨0xf7e681ece874b8c4,0xf88ab8b2fba1bff7⟩
 | 5=>⟨-0x1895356da7946ca9a,-0x187c6bbccfae4ca41⟩
 | _=>⟨0xb83f42e2b8115740,0xbb3482f6b7d9153e⟩
theorem t2_verified : guard false (interval 5200 5240 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 65 5200 5240) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 65 5200 5240).lo ∧ 100*(frac 65 5200 5240).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x10d2593bc989eec5d,0x10fc962bfa94bac02⟩
 | 1=>⟨0xa24380aec46ae991,0xa384bc9481926ead⟩
 | 2=>⟨0x3152f054b4f91e,0x5a28a4af584733⟩
 | 3=>⟨0x19721909804aefabf,0x19f89d666803cba9f⟩
 | 4=>⟨0xf768b5e53827da90,0xf810a5dd4d13d367⟩
 | 5=>⟨-0x18844a9a1510e5bc5,-0x186a9a0366c1aab21⟩
 | _=>⟨0xb5f28461218cce85,0xb912e9027dfe4b07⟩
theorem t3_verified : guard false (interval 5240 5280 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 65 5240 5280) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 65 5240 5280).lo ∧ 100*(frac 65 5240 5280).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B32
