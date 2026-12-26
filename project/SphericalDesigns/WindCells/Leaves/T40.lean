import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B40
namespace SphericalDesigns.Mask.Sample.B40
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b400
 | 1=>b401
 | 2=>b402
 | 3=>b403
 | 4=>b404
 | 5=>b405
 | _=>b406
theorem fromOriginal (g:Nat)(hg:g<7):checked 81 g (bs g)=true:=by
 interval_cases g
 · exact b400_check
 · exact b401_check
 · exact b402_check
 · exact b403_check
 · exact b404_check
 · exact b405_check
 · exact b406_check
def t0 : Nat→ZBox
 | 0=>⟨0xd6bd7582ed95396e,0xd983ca4d4c2a2e45⟩
 | 1=>⟨0xba5de547385ccb8f,0xbb829b316e1d3942⟩
 | 2=>⟨-0x35b1a5d26c7d1b,-0x1ab89eadbe308c⟩
 | 3=>⟨0x10a5606a0092c1507,0x11053dab7227168c6⟩
 | 4=>⟨0xe89037810d45a038,0xe954f819d627c564⟩
 | 5=>⟨-0x170056d948d45ba2d,-0x16ed6b75b35b8adf7⟩
 | _=>⟨0x97094de77e53d402,0x97b182149f5994bc⟩
theorem t0_verified : guard false (interval 6400 6440 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 81 6400 6440) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 81 6400 6440).lo ∧ 100*(frac 81 6400 6440).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xd4e69641c0ea9147,0xd7aeae8e6aef499e⟩
 | 1=>⟨0xbb1f2c71918ac8e0,0xbc448547277469f2⟩
 | 2=>⟨-0x3b8a31f27693c3,-0x2c1dadcc3e29b4⟩
 | 3=>⟨0x10669a559c49de2d9,0x10c5bd83aae42fc27⟩
 | 4=>⟨0xe80eda5666d93484,0xe8d2c2e099c42950⟩
 | 5=>⟨-0x16f5b379a2a1e48e8,-0x16e33f8a469bc738b⟩
 | _=>⟨0x96c531c4d0f55cb0,0x976580ec64dfd0fa⟩
theorem t1_verified : guard false (interval 6440 6480 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 81 6440 6480) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 81 6440 6480).lo ∧ 100*(frac 81 6440 6480).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xd31018cb7b282132,0xd5da779a3f683bd0⟩
 | 1=>⟨0xbbe0111789683099,0xbd0647522feac61c⟩
 | 2=>⟨-0x33399ad1c3d640,-0x191c5136cf1cdc⟩
 | 3=>⟨0x102832b6ba9f41e20,0x1087177e5ab632c9e⟩
 | 4=>⟨0xe78df6e95c6a32ba,0xe851d5807b3a593a⟩
 | 5=>⟨-0x16e97ade84938db60,-0x16d77b216e7c95da9⟩
 | _=>⟨0x9631ef9281cc426a,0x9704aa248e7b240f⟩
theorem t2_verified : guard false (interval 6480 6520 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 81 6480 6520) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 81 6480 6520).lo ∧ 100*(frac 81 6480 6520).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xd13a61b11c736eb5,0xd407b2e8e8f52729⟩
 | 1=>⟨0xbc9ff8bd755a74f0,0xbdc7744d73ce9f59⟩
 | 2=>⟨-0x25f2352ca490a4,0x53a2ffaea8502⟩
 | 3=>⟨0xfea9c463ee020065,0x1049c08c3cb0b1fcc⟩
 | 4=>⟨0xe70dc68646ab2eb3,0xe7d2768ae6ae09c3⟩
 | 5=>⟨-0x16e0bf9fcbe6284a1,-0x16cd91a7d1b8c4bd3⟩
 | _=>⟨0x954b82a669381982,0x968938b5a8a5a23a⟩
theorem t3_verified : guard false (interval 6520 6560 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 81 6520 6560) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 81 6520 6560).lo ∧ 100*(frac 81 6520 6560).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B40
