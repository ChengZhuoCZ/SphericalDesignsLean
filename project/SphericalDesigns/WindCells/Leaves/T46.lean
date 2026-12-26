import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B46
namespace SphericalDesigns.Mask.Sample.B46
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b460
 | 1=>b461
 | 2=>b462
 | 3=>b463
 | 4=>b464
 | 5=>b465
 | _=>b466
theorem fromOriginal (g:Nat)(hg:g<7):checked 93 g (bs g)=true:=by
 interval_cases g
 · exact b460_check
 · exact b461_check
 · exact b462_check
 · exact b463_check
 · exact b464_check
 · exact b465_check
 · exact b466_check
def t0 : Nat→ZBox
 | 0=>⟨0xa9d25aa5feb07227,0xad0d7bc1e5061403⟩
 | 1=>⟨0xcb7e683287e2738f,0xcca15f010554d459⟩
 | 2=>⟨-0x3d05ca99964d12,-0x1533a5e5386e39⟩
 | 3=>⟨0xb7425db996319207,0xbc716fba2a45c052⟩
 | 4=>⟨0xdcd1e300529241bd,0xdd98d67de981dfa4⟩
 | 5=>⟨-0x181f33642f3bfc714,-0x180974c7a88816c95⟩
 | _=>⟨0x870ef909cb4c7a65,0x884cc75794538501⟩
theorem t0_verified : guard false (interval 7360 7400 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 93 7360 7400) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 93 7360 7400).lo ∧ 100*(frac 93 7360 7400).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xa7e309d101dfa9e1,0xab21af3cf3e02837⟩
 | 1=>⟨0xcc2bc9cdfae56766,0xcd4eed6d9bfb1b36⟩
 | 2=>⟨-0x2da0c569742a45,-0x69fa8becacef5⟩
 | 3=>⟨0xb42f5d159386589e,0xb9586e1f6cba4501⟩
 | 4=>⟨0xdc5b538b82dfa8a9,0xdd22154b27f3c2d4⟩
 | 5=>⟨-0x1823df876c252baeb,-0x180ea0a3199691973⟩
 | _=>⟨0x868dc071db039ea0,0x87dc532ff504bd1a⟩
theorem t1_verified : guard false (interval 7400 7440 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 93 7400 7440) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 93 7400 7440).lo ∧ 100*(frac 93 7400 7440).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xa5f20b66ed02f1d8,0xa93589c6989c0288⟩
 | 1=>⟨0xccd887dfb2d17edf,0xcdfc28c39a8df91c⟩
 | 2=>⟨-0x1750830a0ec860,0x13d2bbd9892ed8⟩
 | 3=>⟨0xb11fe29984d29756,0xb647f05a5b8c0040⟩
 | 4=>⟨0xdbe4fa7a3e129c94,0xdcac2d0997037f0a⟩
 | 5=>⟨-0x183a5bbb98d05c921,-0x1818b6a4f2665e424⟩
 | _=>⟨0x8594f2fb968b107e,0x87228a6daa2548b3⟩
theorem t2_verified : guard false (interval 7440 7480 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 93 7440 7480) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 93 7440 7480).lo ∧ 100*(frac 93 7440 7480).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xa3fe84feb77f40a3,0xa748c94fae78b80b⟩
 | 1=>⟨0xcd839c1bce28c9d3,0xcea85a8e83697cec⟩
 | 2=>⟨-0x191545f59c09b,0x2d09ab68adbe07⟩
 | 3=>⟨0xae170360f48eaebc,0xb3433df9a39cc74f⟩
 | 4=>⟨0xdb6e9c8026bf4655,0xdc36cd7ba9d9ab51⟩
 | 5=>⟨-0x1863ed497bd086113,-0x1829012228c3e8c92⟩
 | _=>⟨0x846352e27002be04,0x864e222ecb5c45ef⟩
theorem t3_verified : guard false (interval 7480 7520 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 93 7480 7520) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 93 7480 7520).lo ∧ 100*(frac 93 7480 7520).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B46
