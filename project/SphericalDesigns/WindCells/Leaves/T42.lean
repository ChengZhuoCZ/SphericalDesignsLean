import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B42
namespace SphericalDesigns.Mask.Sample.B42
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b420
 | 1=>b421
 | 2=>b422
 | 3=>b423
 | 4=>b424
 | 5=>b425
 | _=>b426
theorem fromOriginal (g:Nat)(hg:g<7):checked 85 g (bs g)=true:=by
 interval_cases g
 · exact b420_check
 · exact b421_check
 · exact b422_check
 · exact b423_check
 · exact b424_check
 · exact b425_check
 · exact b426_check
def t0 : Nat→ZBox
 | 0=>⟨0xc8068e56a20d3817,0xcaebd46d2f4cac78⟩
 | 1=>⟨0xc05156abf5c879e2,0xc1720ffccea5dfa6⟩
 | 2=>⟨0xe069e89db742a,0x390c029e421409⟩
 | 3=>⟨0xec53f8557c195e45,0xf1f735aae7e678cb⟩
 | 4=>⟨0xe48ca3c0a8d3f904,0xe555fcccc31d66a3⟩
 | 5=>⟨-0x171e1284323ccccd0,-0x16f7a43a5da163532⟩
 | _=>⟨0x8fb87271272c4d5a,0x913d4c0f823cf65c⟩
theorem t0_verified : guard false (interval 6720 6760 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 85 6720 6760) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 85 6720 6760).lo ∧ 100*(frac 85 6720 6760).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xc62bd00ced73db24,0xc9145abedb738372⟩
 | 1=>⟨0xc109e6c2b4bb2f0e,0xc22a6d4c2bd08f32⟩
 | 2=>⟨-0x6eaeb515e4181,0x21d2f0586e0fb2⟩
 | 3=>⟨0xe8bec47b23de2145,0xee5bded5f2f019f7⟩
 | 4=>⟨0xe40c1fcc2a99ffcd,0xe4d57afe67015639⟩
 | 5=>⟨-0x172fea388d1365c21,-0x1710b79215c943550⟩
 | _=>⟨0x8f1d249c56a2e9c8,0x902cebd7d6cf5a11⟩
theorem t1_verified : guard false (interval 6760 6800 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 85 6760 6800) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 85 6760 6800).lo ∧ 100*(frac 85 6760 6800).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xc44ec7d587868208,0xc73b7f5844e2119b⟩
 | 1=>⟨0xc1c1547a843140e4,0xc2e273a63286c6d7⟩
 | 2=>⟨-0x20d7e555372dfa,0x7e8caec01c56e⟩
 | 3=>⟨0xe52d7ed528317fad,0xeac97f09e07c0fef⟩
 | 4=>⟨0xe38bd7c61d34bc5e,0xe4556fca4e2cab12⟩
 | 5=>⟨-0x173fb5870a42b2545,-0x172577c785c429622⟩
 | _=>⟨0x8ea4a3d0713c41eb,0x8f745591b926dc5a⟩
theorem t2_verified : guard false (interval 6800 6840 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 85 6800 6840) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 85 6800 6840).lo ∧ 100*(frac 85 6800 6840).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xc270e5a021d86c28,0xc5623d6a26dcdcc6⟩
 | 1=>⟨0xc277baf74437c039,0xc39a1a4b88a7a9ea⟩
 | 2=>⟨-0x381191fdbde220,-0xc8705cd499575⟩
 | 3=>⟨0xe1a59bd98f122449,0xe745dba46e09813a⟩
 | 4=>⟨0xe30c77be928f6d1d,0xe3d6e235c4ed0b2f⟩
 | 5=>⟨-0x17488cba68359d9de,-0x172edf6ba5ef22c30⟩
 | _=>⟨0x8e5f637261977510,0x8f2e76b0ae6a4db3⟩
theorem t3_verified : guard false (interval 6840 6880 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 85 6840 6880) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 85 6840 6880).lo ∧ 100*(frac 85 6840 6880).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B42
