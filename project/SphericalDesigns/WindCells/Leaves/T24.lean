import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B24
namespace SphericalDesigns.Mask.Sample.B24
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b240
 | 1=>b241
 | 2=>b242
 | 3=>b243
 | 4=>b244
 | 5=>b245
 | _=>b246
theorem fromOriginal (g:Nat)(hg:g<7):checked 49 g (bs g)=true:=by
 interval_cases g
 · exact b240_check
 · exact b241_check
 · exact b242_check
 · exact b243_check
 · exact b244_check
 · exact b245_check
 · exact b246_check
def t0 : Nat→ZBox
 | 0=>⟨0x15974509707611410,0x15c74bbe59939d938⟩
 | 1=>⟨0x7b737164e58a8987,0x7d10772d92e57f9c⟩
 | 2=>⟨0x1fe255ba20f770,0x6d34fb5c082977⟩
 | 3=>⟨0x2c79915e3101c404a,0x2d6a686206c513535⟩
 | 4=>⟨0x101700fb15e61269f,0x1019e640c54e04844⟩
 | 5=>⟨-0x1fe6adb3be421b70a,-0x1f678b1cb33398654⟩
 | _=>⟨0x10d64530b3e5a4bd5,0x113549479788da293⟩
theorem t0_verified : guard false (interval 3840 3880 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 49 3840 3880) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 49 3840 3880).lo ∧ 100*(frac 49 3840 3880).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x156f38a88ebf7af03,0x159ecdae70a5f270e⟩
 | 1=>⟨0x7ccfdb00ac9e795d,0x7e678623d6c6dc43⟩
 | 2=>⟨-0x16ee1d26f5f0e0,0x327598ee7899e6⟩
 | 3=>⟨0x2bb365969b3e336c2,0x2c9f17cf331ff5182⟩
 | 4=>⟨0x101985a755ce6a20c,0x101b842ffd30a7982⟩
 | 5=>⟨-0x1f7e2ff1d5c445d6e,-0x1efff807ea3abef40⟩
 | _=>⟨0x1093c1d6a07f18ba2,0x10e429079161a4488⟩
theorem t1_verified : guard false (interval 3880 3920 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 49 3880 3920) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 49 3880 3920).lo ∧ 100*(frac 49 3880 3920).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x154769f5ade2ed711,0x1576d61ae0e5b6a42⟩
 | 1=>⟨0x7e2650d8ad906974,0x7fbc2f18a09c4234⟩
 | 2=>⟨-0x510dfaefdb0124,-0xb79099883cc31⟩
 | 3=>⟨0x2aef95db6ae4b0c14,0x2bd8ff2e9b96d745e⟩
 | 4=>⟨0x101b3ae62ea75d47c,0x101ccf9834bc457c7⟩
 | 5=>⟨-0x1f1420dc74c9ae4df,-0x1e96d57fc4a2021e3⟩
 | _=>⟨0x1056ad962ecc285a8,0x10a014ad7a7b3273d⟩
theorem t2_verified : guard false (interval 3920 3960 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 49 3920 3960) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 49 3920 3960).lo ∧ 100*(frac 49 3920 3960).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x15201cdb76a6c4196,0x154fac327d8bc83a3⟩
 | 1=>⟨0x7f75499a1690c5ae,0x810c8cca3114b028⟩
 | 2=>⟨-0x806ad443a2db43,-0x35dff9260daa9c⟩
 | 3=>⟨0x2a30b0e142adde2b1,0x2b1aa84629900cb5d⟩
 | 4=>⟨0x101bf18500582ff56,0x101d8b1230ded82e5⟩
 | 5=>⟨-0x1eb1395c1e3196359,-0x1e319cebb930e5419⟩
 | _=>⟨0x10229b53af98c0348,0x106d0546532aed386⟩
theorem t3_verified : guard false (interval 3960 4000 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 49 3960 4000) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 49 3960 4000).lo ∧ 100*(frac 49 3960 4000).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B24
