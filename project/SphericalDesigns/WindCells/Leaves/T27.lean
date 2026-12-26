import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B27
namespace SphericalDesigns.Mask.Sample.B27
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b270
 | 1=>b271
 | 2=>b272
 | 3=>b273
 | 4=>b274
 | 5=>b275
 | _=>b276
theorem fromOriginal (g:Nat)(hg:g<7):checked 55 g (bs g)=true:=by
 interval_cases g
 · exact b270_check
 · exact b271_check
 · exact b272_check
 · exact b273_check
 · exact b274_check
 · exact b275_check
 · exact b276_check
def t0 : Nat→ZBox
 | 0=>⟨0x13d06b7ade8d8bae5,0x13fd2830d2c158ed2⟩
 | 1=>⟨0x8a9e5a192822f11a,0x8c0927932d737454⟩
 | 2=>⟨0x2bd4df1f37214a,0x6a04641636226a⟩
 | 3=>⟨0x24513a59f210cdd66,0x250e753ad6f574fe3⟩
 | 4=>⟨0x100a86a6b8da25db0,0x10102c827c88330c0⟩
 | 5=>⟨-0x1c7d5ea7188ebd0f1,-0x1c24aee4e3b0181ee⟩
 | _=>⟨0xe3aa814411af6111,0xe7ee0a7d35da098d⟩
theorem t0_verified : guard false (interval 4320 4360 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 55 4320 4360) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 55 4320 4360).lo ∧ 100*(frac 55 4320 4360).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x13ac743ee0602db3a,0x13d8f0b5d13776b6b⟩
 | 1=>⟨0x8bc447fc81e18878,0x8d2b98a9d7dfce31⟩
 | 2=>⟨0x60d57af4568c3,0x40365237001d2e⟩
 | 3=>⟨0x23bb16ceeef838cf4,0x2475039aeab02bb21⟩
 | 4=>⟨0x10064d689809aea48,0x100bf54b9e3cdd194⟩
 | 5=>⟨-0x1c39f699dec34a152,-0x1be2213b87354df6c⟩
 | _=>⟨0xe0cf2629a6fd6a4d,0xe46cd73799ad7f13⟩
theorem t1_verified : guard false (interval 4360 4400 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 55 4360 4400) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 55 4360 4400).lo ∧ 100*(frac 55 4360 4400).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x1388a48d20c118c71,0x13b510de5dad45009⟩
 | 1=>⟨0x8ce615def19b013a,0x8e4c6993bfd53057⟩
 | 2=>⟨-0x29cb40be008d48,0x116c0ae793920b⟩
 | 3=>⟨0x23267a1b5850549a8,0x23def7851389f0335⟩
 | 4=>⟨0x10018ed3f775c561f,0x10076aff5cda76f1c⟩
 | 5=>⟨-0x1bf34fe77ef2c8066,-0x1b99c44fb54d698b4⟩
 | _=>⟨0xde32fb99a135098a,0xe17a0584d647549c⟩
theorem t2_verified : guard false (interval 4400 4440 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 55 4400 4440) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 55 4400 4440).lo ∧ 100*(frac 55 4400 4440).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x13652f69d82be00a4,0x1391be1d015a7301e⟩
 | 1=>⟨0x8e02bf5fd45e6506,0x8f6a5c6ab1509581⟩
 | 2=>⟨-0x559aebd84fdac8,-0x16c8667e5d99bd⟩
 | 3=>⟨0x22952451d2bece02b,0x234e1146e37fe63db⟩
 | 4=>⟨0xffc925cffc0e3e29,0x1002c4ac0cefbc931⟩
 | 5=>⟨-0x1bad13bb8825a3875,-0x1b51c4bcc0f36defa⟩
 | _=>⟨0xdc0fe492cf7ef983,0xdf5c73ea328f007f⟩
theorem t3_verified : guard false (interval 4440 4480 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 55 4440 4480) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 55 4440 4480).lo ∧ 100*(frac 55 4440 4480).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B27
