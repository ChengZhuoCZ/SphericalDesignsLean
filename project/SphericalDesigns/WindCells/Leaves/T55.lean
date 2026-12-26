import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B55
namespace SphericalDesigns.Mask.Sample.B55
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b550
 | 1=>b551
 | 2=>b552
 | 3=>b553
 | 4=>b554
 | 5=>b555
 | _=>b556
theorem fromOriginal (g:Nat)(hg:g<7):checked 111 g (bs g)=true:=by
 interval_cases g
 · exact b550_check
 · exact b551_check
 · exact b552_check
 · exact b553_check
 · exact b554_check
 · exact b555_check
 · exact b556_check
def t0 : Nat→ZBox
 | 0=>⟨0x5827e229bd8678e9,0x5cd8d15dfa3b462c⟩
 | 1=>⟨0xe2251918bb672cc3,0xe301dc6b5897a3f6⟩
 | 2=>⟨0x10ad9a098eb32b,0x3378306aaec4c2⟩
 | 3=>⟨0x4fcedeb99cad7fc5,0x54899cad85269e92⟩
 | 4=>⟨0xcd74700a65aba4fe,0xce09d97bba2d797c⟩
 | 5=>⟨-0x26b8878d2924a83f5,-0x240f45276204b023b⟩
 | _=>⟨0x751e8602a6718a3d,0x7613ed14dae173b7⟩
theorem t0_verified : guard false (interval 8800 8820 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 111 8800 8820) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 111 8800 8820).lo ∧ 100*(frac 111 8800 8820).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x56a345f5ff94bf13,0x5b54f66587649047⟩
 | 1=>⟨0xe270400d2a37128e,0xe34d7c59d8a17779⟩
 | 2=>⟨0xf093bd510fe97,0x2e8cff5a9ca605⟩
 | 3=>⟨0x4e3ef9f0caabf8cb,0x52fab37ed782f5d9⟩
 | 4=>⟨0xcd41b9479ae5a498,0xcdd679d441a6c466⟩
 | 5=>⟨-0x2769e73c5764134e1,-0x24f7bc5a36262ac83⟩
 | _=>⟨0x75539c12e791f478,0x7623e5b0687893d3⟩
theorem t1_verified : guard false (interval 8820 8840 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 111 8820 8840) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 111 8820 8840).lo ∧ 100*(frac 111 8820 8840).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x55161417188dd66e,0x59c99958aaf0fe16⟩
 | 1=>⟨0xe2bb7846bb463abf,0xe3993f06b59f0e7e⟩
 | 2=>⟨0x9acb7350dc860,0x2722ce03db8705⟩
 | 3=>⟨0x4ca91da73d3e6d8e,0x5166d2739fc3abc2⟩
 | 4=>⟨0xcd0f4be26938f364,0xcda37160a81f8df8⟩
 | 5=>⟨-0x281406c95d9097340,-0x25d9ff7a154a0a071⟩
 | _=>⟨0x75974e14687e16ba,0x763adefea19003aa⟩
theorem t2_verified : guard false (interval 8840 8860 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 111 8840 8860) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 111 8840 8860).lo ∧ 100*(frac 111 8840 8860).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x5376b4ff7483e4cd,0x5837dcbc921e572d⟩
 | 1=>⟨0xe306b6f114fde0b0,0xe3e548e214130b56⟩
 | 2=>⟨-0x1193b6c57d0a7,0x1ed217044e94be⟩
 | 3=>⟨0x4b075216dc5aad30,0x4fcf0f31aced64c3⟩
 | 4=>⟨0xccdcb87692d53e72,0xcd70c6be8b9d325a⟩
 | 5=>⟨-0x28ccffd0cc9aee1f2,-0x26ad593d490cd4c12⟩
 | _=>⟨0x75dc6b7f5d91db75,0x766a7096dbf1e338⟩
theorem t3_verified : guard false (interval 8860 8880 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 111 8860 8880) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 111 8860 8880).lo ∧ 100*(frac 111 8860 8880).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x51d061b08731ec5d,0x569ecc6510526e62⟩
 | 1=>⟨0xe35212318c1fef2c,0xe431632ea1703bf4⟩
 | 2=>⟨-0xcfdaf6a7dc17b,0x147f14e1c4c0c8⟩
 | 3=>⟨0x49613c5ff7c09f6e,0x4e3289792b588290⟩
 | 4=>⟨0xccaa75773349d8cd,0xcd3e7836fa541605⟩
 | 5=>⟨-0x297105878799efe88,-0x2770346a292232d55⟩
 | _=>⟨0x761826c6af246890,0x76836588a5fc3643⟩
theorem t4_verified : guard false (interval 8880 8900 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 111 8880 8900) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 111 8880 8900).lo ∧ 100*(frac 111 8880 8900).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x5024700d94611957,0x54ff70d63022f5b8⟩
 | 1=>⟨0xe39d7af62ccd7552,0xe47d774aaa3a954b⟩
 | 2=>⟨-0x18bc110422eca3,0x938d10f35e184⟩
 | 3=>⟨0x47b7fe46dbb5c3f1,0x4c9226fc5123e0d7⟩
 | 4=>⟨0xcc7878616844fb3f,0xcd0c7fdf07bf0e69⟩
 | 5=>⟨-0x29fc1415656ad13e7,-0x281c5890022133c21⟩
 | _=>⟨0x75d7d149504bc575,0x7677f66c3d6ecb0e⟩
theorem t5_verified : guard false (interval 8900 8920 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 111 8900 8920) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 111 8900 8920).lo ∧ 100*(frac 111 8900 8920).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x4e73930b15de6dc7,0x5363ea5907eb9295⟩
 | 1=>⟨0xe3e8ae667c92f419,0xe4c9790f06ac12ec⟩
 | 2=>⟨-0x235b68a6b3e8ac,0x5e0fb929c23c⟩
 | 3=>⟨0x460c3c9e1a69af60,0x4af469582363428e⟩
 | 4=>⟨0xcc4684083d22b6c5,0xccdb293767aae3f3⟩
 | 5=>⟨-0x2a779e72d6e4cf5e9,-0x288dad9520ea398f5⟩
 | _=>⟨0x755319f229bbc8dd,0x765769f02cfc6729⟩
theorem t6_verified : guard false (interval 8920 8940 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 111 8920 8940) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 111 8920 8940).lo ∧ 100*(frac 111 8920 8940).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x4cbe453e6a66ae71,0x51c3cbe3a2c3c2d5⟩
 | 1=>⟨0xe4339e46f2a59635,0xe5154c22094c48fb⟩
 | 2=>⟨-0x2be463a390bd21,-0x60d1cc06b0bca⟩
 | 3=>⟨0x445e68d71d244755,0x49546a0f8ce56f21⟩
 | 4=>⟨0xcc148c08e30b4b49,0xcca9f5db8a3701c2⟩
 | 5=>⟨-0x2aebdbbea9fd5fb66,-0x28ebae70b7cec5b6b⟩
 | _=>⟨0x749510772ba12b67,0x762b250c0b5a36ca⟩
theorem t7_verified : guard false (interval 8940 8960 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 111 8940 8960) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 111 8940 8960).lo ∧ 100*(frac 111 8940 8960).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B55
