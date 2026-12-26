import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B28
namespace SphericalDesigns.Mask.Sample.B28
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b280
 | 1=>b281
 | 2=>b282
 | 3=>b283
 | 4=>b284
 | 5=>b285
 | _=>b286
theorem fromOriginal (g:Nat)(hg:g<7):checked 57 g (bs g)=true:=by
 interval_cases g
 · exact b280_check
 · exact b281_check
 · exact b282_check
 · exact b283_check
 · exact b284_check
 · exact b285_check
 · exact b286_check
def t0 : Nat→ZBox
 | 0=>⟨0x1342c0bea369324f3,0x136e61c8fc3a2b5cf⟩
 | 1=>⟨0x8f20023db572abb2,0x908093e4db7680e8⟩
 | 2=>⟨-0x5f37e9716285dd,-0x3ef1670143a6f7⟩
 | 3=>⟨0x220d4e08421f099f5,0x22bccc2ee523af808⟩
 | 4=>⟨0xff77933d79ebad70,0xffe1432088481ef9⟩
 | 5=>⟨-0x1b67ace864ab10481,-0x1b15661e9130d8820⟩
 | _=>⟨0xdafa8dd45ad854d3,0xdd2a9038ccc5a9a2⟩
theorem t0_verified : guard false (interval 4480 4520 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 57 4480 4520) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 57 4480 4520).lo ∧ 100*(frac 57 4480 4520).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x132020e82cf03daff,0x134b8d222c78f15b3⟩
 | 1=>⟨0x90395e31c8eee32b,0x9198afb9c352d5d8⟩
 | 2=>⟨-0x6533062b86e113,-0x505555af30be19⟩
 | 3=>⟨0x2183e1e05666ba77a,0x223078e78905e5358⟩
 | 4=>⟨0xff251d1234bafa75,0xff8f3a4d6d63c70b⟩
 | 5=>⟨-0x1b2547ac1baf848e1,-0x1add352eba9802366⟩
 | _=>⟨0xd967ecede856dd75,0xdb870c4cfc6d6e57⟩
theorem t1_verified : guard false (interval 4520 4560 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 57 4520 4560) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 57 4520 4560).lo ∧ 100*(frac 57 4520 4560).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x12fda103c165d3ba7,0x132908004ed6d39de⟩
 | 1=>⟨0x9150a64d7f225e4f,0x92afe1693b0af8ca⟩
 | 2=>⟨-0x55f7381f108802,-0x33fe07ca9882b5⟩
 | 3=>⟨0x20fbc4dc785909cc2,0x21a726aff8408eb88⟩
 | 4=>⟨0xfecf048b2da88c48,0xff3b13499bd4877b⟩
 | 5=>⟨-0x1aeb6d775f8074f70,-0x1aa8c7f35d16eabeb⟩
 | _=>⟨0xd792140907cc73a4,0xd9dbb13be3528875⟩
theorem t2_verified : guard false (interval 4560 4600 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 57 4560 4600) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 57 4560 4600).lo ∧ 100*(frac 57 4560 4600).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x12db5c0f9c36a9b9c,0x1306ea28eb5fcad82⟩
 | 1=>⟨0x92646224951e4ab8,0x93c4d8c5c0f65ddb⟩
 | 2=>⟨-0x3f6d6915fee24f,-0x6dedde1c2e98f⟩
 | 3=>⟨0x2076640082373f0c2,0x212237976bbeaca14⟩
 | 4=>⟨0xfe75fd1ca8e4da4e,0xfee5d344685aa51e⟩
 | 5=>⟨-0x1abf7c5674821974b,-0x1a7cebe0a7b2c00cb⟩
 | _=>⟨0xd56207b37396602e,0xd816073e6bbd6b3d⟩
theorem t3_verified : guard false (interval 4600 4640 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 57 4600 4640) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 57 4600 4640).lo ∧ 100*(frac 57 4600 4640).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B28
