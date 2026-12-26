import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B36
namespace SphericalDesigns.Mask.Sample.B36
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b360
 | 1=>b361
 | 2=>b362
 | 3=>b363
 | 4=>b364
 | 5=>b365
 | _=>b366
theorem fromOriginal (g:Nat)(hg:g<7):checked 73 g (bs g)=true:=by
 interval_cases g
 · exact b360_check
 · exact b361_check
 · exact b362_check
 · exact b363_check
 · exact b364_check
 · exact b365_check
 · exact b366_check
def t0 : Nat→ZBox
 | 0=>⟨0xf4578be2c1f24e7f,0xf6fdaab66b289ca9⟩
 | 1=>⟨0xada9cd6508125889,0xaed6aa9168e23686⟩
 | 2=>⟨0x240bf853ff819d,0x4e51621ad763c6⟩
 | 3=>⟨0x1508b24013be3c1dc,0x15788ea7ff69bd1ba⟩
 | 4=>⟨0xf0cfaf9a944e77df,0xf18d0ee2212e647d⟩
 | 5=>⟨-0x1771bcec21e95fb81,-0x176222438ee8d322e⟩
 | _=>⟨0xa51f829b88bce3f6,0xa77e847057d737b9⟩
theorem t0_verified : guard false (interval 5760 5800 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 73 5760 5800) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 73 5760 5800).lo ∧ 100*(frac 73 5760 5800).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xf2776619276f1195,0xf51f4da979a956e5⟩
 | 1=>⟨0xae7e7105cfcf5088,0xafaa09e983a350b7⟩
 | 2=>⟨0x127e3b7117ffcc,0x3b09d30b66695a⟩
 | 3=>⟨0x14ba8d372d95701b1,0x15296c2b296f975b7⟩
 | 4=>⟨0xf04a173bd1a7e880,0xf10809c5da608598⟩
 | 5=>⟨-0x176a2699b63a9df4b,-0x175a8cf30bb0cf127⟩
 | _=>⟨0xa3d1e43bd3bf8758,0xa5c4fa00e700befa⟩
theorem t1_verified : guard false (interval 5800 5840 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 73 5800 5840) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 73 5800 5840).lo ∧ 100*(frac 73 5800 5840).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xf0978904bfd408e0,0xf34199db9cf09b60⟩
 | 1=>⟨0xaf5114695cc5c99f,0xb07cafd095539fd6⟩
 | 2=>⟨-0xe05d1deddba33,0x1f3c236218dbc4⟩
 | 3=>⟨0x146ce7176e444a03c,0x14db6b3df8235ca25⟩
 | 4=>⟨0xefc3c2ec64fbc161,0xf082a0b292738d9c⟩
 | 5=>⟨-0x175fa33b514654fcb,-0x174cfccc8c7c84644⟩
 | _=>⟨0xa2a72e398c869bd1,0xa45ceeb066c15e40⟩
theorem t2_verified : guard false (interval 5840 5880 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 73 5840 5880) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 73 5840 5880).lo ∧ 100*(frac 73 5840 5880).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xeeb89c1a3fbcec35,0xf16572370d248e61⟩
 | 1=>⟨0xb0215de4c24f961c,0xb14e26ddc873aa54⟩
 | 2=>⟨-0x2f01065a475015,0x2da92007b2d24⟩
 | 3=>⟨0x142062ed465b09f69,0x148f2ebbd06050692⟩
 | 4=>⟨0xef3da7513d83f2d9,0xeffd6d0afafac8c4⟩
 | 5=>⟨-0x175360438d418904f,-0x173b24925361f2983⟩
 | _=>⟨0xa1cfeceb6eef9020,0xa37f442f9782fe85⟩
theorem t3_verified : guard false (interval 5880 5920 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 73 5880 5920) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 73 5880 5920).lo ∧ 100*(frac 73 5880 5920).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B36
