import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B25
namespace SphericalDesigns.Mask.Sample.B25
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b250
 | 1=>b251
 | 2=>b252
 | 3=>b253
 | 4=>b254
 | 5=>b255
 | _=>b256
theorem fromOriginal (g:Nat)(hg:g<7):checked 51 g (bs g)=true:=by
 interval_cases g
 · exact b250_check
 · exact b251_check
 · exact b252_check
 · exact b253_check
 · exact b254_check
 · exact b255_check
 · exact b256_check
def t0 : Nat→ZBox
 | 0=>⟨0x14fa3124a7ea7ca19,0x15287378fce1fb981⟩
 | 1=>⟨0x80c4f0dd4ddfac6b,0x825153db367dde34⟩
 | 2=>⟨-0x8681b123492a9d,-0x5db21a49a8c451⟩
 | 3=>⟨0x297f7ca1a26e75f44,0x2a5bc9036b28ad0f8⟩
 | 4=>⟨0x101c88aaf22a5256b,0x101d55c27dfdf3b3b⟩
 | 5=>⟨-0x1e4dffb5ad615731f,-0x1de782b55a1e1c9b8⟩
 | _=>⟨0xffff728b92e8d28b,0x10394e567010fb92c⟩
theorem t0_verified : guard false (interval 4000 4040 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 51 4000 4040) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 51 4000 4040).lo ∧ 100*(frac 51 4000 4040).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x14d3ff8cd97187c45,0x1501f5cd82400e933⟩
 | 1=>⟨0x820eaee7603f898f,0x83983164e9d99ac3⟩
 | 2=>⟨-0x7e9ada07f8ac18,-0x577d08dc9b2dd8⟩
 | 3=>⟨0x28cc3351681ea08c3,0x29a43ae33b92309be⟩
 | 4=>⟨0x101c49b3b073099a9,0x101d1b89945303b62⟩
 | 5=>⟨-0x1df797fd2a7613e1a,-0x1da034c653f9753aa⟩
 | _=>⟨0xfd47e7b0298f6413,0x100cc7aefe385e0cf⟩
theorem t1_verified : guard false (interval 4040 4080 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 51 4040 4080) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 51 4040 4080).lo ∧ 100*(frac 51 4040 4080).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x14adf6dcdb9152ec0,0x14dbde08c7b76fe36⟩
 | 1=>⟨0x8354db623f3c6e49,0x84dd712d906664de⟩
 | 2=>⟨-0x5f53acbcbfc5fd,-0x2b0b0391bb4230⟩
 | 3=>⟨0x281ad75c172abe790,0x28f10db7354de0ce8⟩
 | 4=>⟨0x101b5a6252a9bb0d7,0x101c73d5be5e32848⟩
 | 5=>⟨-0x1dae8931c1cfb9700,-0x1d5e938367a3f8efe⟩
 | _=>⟨0xfa2b556fd3773f8a,0xfde6f17c01af998e⟩
theorem t2_verified : guard false (interval 4080 4120 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 51 4080 4120) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 51 4080 4120).lo ∧ 100*(frac 51 4080 4120).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x148837eb2530219b8,0x14b64744ff563705a⟩
 | 1=>⟨0x8495019b260187e9,0x861edb4796344f66⟩
 | 2=>⟨-0x3971c2717a6f04,0x1049e83e555135⟩
 | 3=>⟨0x276d6f4a641332082,0x2844330a59fe49018⟩
 | 4=>⟨0x1019ed3268bebd68f,0x101b96d295cfd5782⟩
 | 5=>⟨-0x1d77a4d27e8bd46f1,-0x1d26cc6fa893ce960⟩
 | _=>⟨0xf6a43366e3dd62d5,0xfadd3a1d5af42fe2⟩
theorem t3_verified : guard false (interval 4120 4160 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 51 4120 4160) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 51 4120 4160).lo ∧ 100*(frac 51 4120 4160).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B25
