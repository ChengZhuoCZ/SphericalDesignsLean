import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B39
namespace SphericalDesigns.Mask.Sample.B39
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b390
 | 1=>b391
 | 2=>b392
 | 3=>b393
 | 4=>b394
 | 5=>b395
 | _=>b396
theorem fromOriginal (g:Nat)(hg:g<7):checked 79 g (bs g)=true:=by
 interval_cases g
 · exact b390_check
 · exact b391_check
 · exact b392_check
 · exact b393_check
 · exact b394_check
 · exact b395_check
 · exact b396_check
def t0 : Nat→ZBox
 | 0=>⟨0xde1da813f2d81286,0xe0d91cf74489583e⟩
 | 1=>⟨0xb75139d852cff861,0xb876547b12d8074b⟩
 | 2=>⟨0x1b079dff5ccc9d,0x4572a527ae86a5⟩
 | 3=>⟨0x11a83e3f9c22eca14,0x120b63d2acf328bec⟩
 | 4=>⟨0xea9ef1fce051e3f4,0xeb6406fc4e51cb3c⟩
 | 5=>⟨-0x16fb528ef3af3acd1,-0x16ee0c8721235c519⟩
 | _=>⟨0x99457f8248c5bf56,0x9b3add2951c11951⟩
theorem t0_verified : guard false (interval 6240 6280 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 79 6240 6280) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 79 6240 6280).lo ∧ 100*(frac 79 6240 6280).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xdc45aecfb247620c,0xdf03fbb42f19fb91⟩
 | 1=>⟨0xb8166287da005d7d,0xb93abba46a18785b⟩
 | 2=>⟨0x8981e101a4bac,0x312bc980682139⟩
 | 3=>⟨0x116622fad7f5dc40a,0x11c8a366f1555afc5⟩
 | 4=>⟨0xea1a33da5a83bee4,0xeadfe1d76c0a70d4⟩
 | 5=>⟨-0x16ffc2938266ac2dd,-0x16f71e187bcb47040⟩
 | _=>⟨0x984e427f4e926bc7,0x99d93f5e8b970edc⟩
theorem t1_verified : guard false (interval 6280 6320 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 79 6280 6320) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 79 6280 6320).lo ∧ 100*(frac 79 6280 6320).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xda6d1aa719881b77,0xdd2e873fd76d89f6⟩
 | 1=>⟨0xb8d9f9e5c0d4406f,0xb9fe997b5fdf516e⟩
 | 2=>⟨-0x154194f8d15c56,0x168df3b742129b⟩
 | 3=>⟨0x1124617b69b42c312,0x1186b094e6a85d273⟩
 | 4=>⟨0xe9956facd5c420d8,0xea5bb13afda48067⟩
 | 5=>⟨-0x1702ea86e09f544a5,-0x16fd6ca5febd027e8⟩
 | _=>⟨0x9779f228aa2d2599,0x98c690ba5c664123⟩
theorem t2_verified : guard false (interval 6320 6360 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 79 6320 6360) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 79 6320 6360).lo ∧ 100*(frac 79 6320 6360).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xd8948a5dcfacad61,0xdb591bdb58daf710⟩
 | 1=>⟨0xb99bdc682840d495,0xbac1afb86724ae39⟩
 | 2=>⟨-0x314f4f7b7e6061,-0x2a22a316aeccd⟩
 | 3=>⟨0x10e3704168ca5ab5f,0x114603c535d25a17f⟩
 | 4=>⟨0xe911292549521d46,0xe9d85e84eac3f5cd⟩
 | 5=>⟨-0x170171869b7854d87,-0x16f7a9e75bfb03dae⟩
 | _=>⟨0x96ede3a6df2a35ad,0x98355360383ba965⟩
theorem t3_verified : guard false (interval 6360 6400 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 79 6360 6400) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 79 6360 6400).lo ∧ 100*(frac 79 6360 6400).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B39
