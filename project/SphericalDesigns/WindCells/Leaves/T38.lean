import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B38
namespace SphericalDesigns.Mask.Sample.B38
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b380
 | 1=>b381
 | 2=>b382
 | 3=>b383
 | 4=>b384
 | 5=>b385
 | _=>b386
theorem fromOriginal (g:Nat)(hg:g<7):checked 77 g (bs g)=true:=by
 interval_cases g
 · exact b380_check
 · exact b381_check
 · exact b382_check
 · exact b383_check
 · exact b384_check
 · exact b385_check
 · exact b386_check
def t0 : Nat→ZBox
 | 0=>⟨0xe57ab7785a755b3d,0xe8292042e1bbc04d⟩
 | 1=>⟨0xb42a82b685b46984,0xb55564c9f1e60bda⟩
 | 2=>⟨-0x23cfa337ce9bb0,0xf1f0e725cdb99⟩
 | 3=>⟨0x12b85ab495fadf5d6,0x131f027239c65871c⟩
 | 4=>⟨0xecadf1e79cacbbd6,0xed6cccda58d4aec3⟩
 | 5=>⟨-0x16fab8230641ef048,-0x16ec4606a9bc440d8⟩
 | _=>⟨0x9ea5e0d02b04b5e6,0xa0cdb2c948203084⟩
theorem t0_verified : guard false (interval 6080 6120 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 77 6080 6120) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 77 6080 6120).lo ∧ 100*(frac 77 6080 6120).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xe3a3e9d646b83a4c,0xe6546fa9d174c725⟩
 | 1=>⟨0xb4f6d8040b628c65,0xb620ad59a43f506c⟩
 | 2=>⟨-0x1a03ad0040128,0x27a684d536ace9⟩
 | 3=>⟨0x1272e0a7c861ce3a0,0x12d8b6c149051b83d⟩
 | 4=>⟨0xec2b82e3677fe2db,0xeceb1b98b3c76e8d⟩
 | 5=>⟨-0x16ef54b4387674c72,-0x16e98c878a8a8e191⟩
 | _=>⟨0x9d6a298a2635ffb1,0x9f8cd9af647c2be4⟩
theorem t1_verified : guard false (interval 6120 6160 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 77 6120 6160) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 77 6120 6160).lo ∧ 100*(frac 77 6120 6160).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xe1cd10b64372c78d,0xe4806982673c59f7⟩
 | 1=>⟨0xb5c182c07a313eba,0xb6eb3acdf767f59b⟩
 | 2=>⟨0x1b9b74c22a6e91,0x3dba985df888ac⟩
 | 3=>⟨0x122dcd3ec2555b320,0x129361ea28708cfbe⟩
 | 4=>⟨0xeba7fbf2f911d9fb,0xec68f75248109a01⟩
 | 5=>⟨-0x16eea62a3a8fd6ac7,-0x16e9757736f2c41d7⟩
 | _=>⟨0x9bddbc4a31fbf2e2,0x9e1d8dd924e63ba5⟩
theorem t2_verified : guard false (interval 6160 6200 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 77 6160 6200) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 77 6160 6200).lo ∧ 100*(frac 77 6160 6200).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xdff5af8bbffebbb0,0xe2ac7b69d99248ec⟩
 | 1=>⟨0xb689383ca05e5fee,0xb7b3eb4f0b2e3400⟩
 | 2=>⟨0x259fe4a1611095,0x4854327a82bf04⟩
 | 3=>⟨0x11e995c704cf0f007,0x124f741445dc98ef3⟩
 | 4=>⟨0xeb23977fc141d631,0xebe67f3f412e0f4b⟩
 | 5=>⟨-0x16f715eaa5ae57199,-0x16eb865b9c273737d⟩
 | _=>⟨0x9a4a76ad0c8dd5b1,0x9ca935b17f21acad⟩
theorem t3_verified : guard false (interval 6200 6240 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 77 6200 6240) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 77 6200 6240).lo ∧ 100*(frac 77 6200 6240).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B38
