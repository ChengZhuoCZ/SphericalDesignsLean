import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B35
namespace SphericalDesigns.Mask.Sample.B35
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b350
 | 1=>b351
 | 2=>b352
 | 3=>b353
 | 4=>b354
 | 5=>b355
 | _=>b356
theorem fromOriginal (g:Nat)(hg:g<7):checked 71 g (bs g)=true:=by
 interval_cases g
 · exact b350_check
 · exact b351_check
 · exact b352_check
 · exact b353_check
 · exact b354_check
 · exact b355_check
 · exact b356_check
def t0 : Nat→ZBox
 | 0=>⟨0xfbdd7fd1e0ebd255,0xfe7c930e89b7b22a⟩
 | 1=>⟨0xaa41bfbb8b0b8e07,0xab75ceddc906211b⟩
 | 2=>⟨-0x29d68387a77020,0xb5a1b96bd0633⟩
 | 3=>⟨0x164c2bf1c98ca0f36,0x16c0f9af8ad2a087b⟩
 | 4=>⟨0xf2ddc76523937e3e,0xf3925f9033dadb66⟩
 | 5=>⟨-0x179ab207875919720,-0x17828c6e63394c576⟩
 | _=>⟨0xaba41319678b7263,0xae069daee1cfb65b⟩
theorem t0_verified : guard false (interval 5600 5640 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 71 5600 5640) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 71 5600 5640).lo ∧ 100*(frac 71 5600 5640).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xf9fb034571780c90,0xfc9b49b6601c91a2⟩
 | 1=>⟨0xab1edec88c88e09f,0xac5193a30120b446⟩
 | 2=>⟨-0x4e932c3dacb5f,0x277eaa7a833fd9⟩
 | 3=>⟨0x15f957d41544368f0,0x166cfe41e06e5e996⟩
 | 4=>⟨0xf25cb1c3121726f3,0xf311fab971cba846⟩
 | 5=>⟨-0x17883887fbc095e91,-0x177736768aab54db3⟩
 | _=>⟨0xaa337c8f747f2fae,0xac91d02fc79b91db⟩
theorem t1_verified : guard false (interval 5640 5680 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 71 5640 5680) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 71 5640 5680).lo ∧ 100*(frac 71 5640 5680).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xf818e85308e0f1ee,0xfabb3d8b8d6995e9⟩
 | 1=>⟨0xabfa0d2518573baf,0xad2c7d8c1d1080ad⟩
 | 2=>⟨0x1bc48d5130d9aa,0x418bff63017de9⟩
 | 3=>⟨0x15a70f9297c11a588,0x161a4d5b6725168a6⟩
 | 4=>⟨0xf1d9bd22d2afad45,0xf290b08df0a8974e⟩
 | 5=>⟨-0x177b97928ccc638d0,-0x176de7a26daf02c61⟩
 | _=>⟨0xa8642bb36ebc33a2,0xaae5a1a16212ddc4⟩
theorem t2_verified : guard false (interval 5680 5720 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 71 5680 5720) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 71 5680 5720).lo ∧ 100*(frac 71 5680 5720).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xf63757fc4ddcf4dd,0xf8dc6a7f3ee210d2⟩
 | 1=>⟨0xacd1c41b549cd33e,0xae053850fb424f3a⟩
 | 2=>⟨0x290fe1362f3045,0x502266dc7ddc67⟩
 | 3=>⟨0x1555f6bd33b720157,0x15c9849ce140efc89⟩
 | 4=>⟨0xf15553d09e0d4d9e,0xf20ed75b8a170309⟩
 | 5=>⟨-0x177537f86755414bd,-0x176717625bb65010f⟩
 | _=>⟨0xa6824323ca5e1db4,0xa93031d7df12a979⟩
theorem t3_verified : guard false (interval 5720 5760 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 71 5720 5760) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 71 5720 5760).lo ∧ 100*(frac 71 5720 5760).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B35
