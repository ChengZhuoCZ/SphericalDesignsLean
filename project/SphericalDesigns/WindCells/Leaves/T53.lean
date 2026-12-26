import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B53
namespace SphericalDesigns.Mask.Sample.B53
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b530
 | 1=>b531
 | 2=>b532
 | 3=>b533
 | 4=>b534
 | 5=>b535
 | _=>b536
theorem fromOriginal (g:Nat)(hg:g<7):checked 107 g (bs g)=true:=by
 interval_cases g
 · exact b530_check
 · exact b531_check
 · exact b532_check
 · exact b533_check
 · exact b534_check
 · exact b535_check
 · exact b536_check
def t0 : Nat→ZBox
 | 0=>⟨0x6e4afb3c48400f7d,0x71ebc4680c44788e⟩
 | 1=>⟨0xdd5cf87adf5a424a,0xde34f6cf24fde18b⟩
 | 2=>⟨-0x7f1da489abfbe,0x210a50fbef5ae1⟩
 | 3=>⟨0x679bc1a20985b177,0x6ba6d8394d7c4f8d⟩
 | 4=>⟨0xd0b2e5cb9dbef63a,0xd14622850be677b0⟩
 | 5=>⟨-0x2017d4d307379fb6d,-0x1f186ae2f8a802476⟩
 | _=>⟨0x78d6e1afb7fba878,0x797265f29536d340⟩
theorem t0_verified : guard false (interval 8480 8500 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 107 8480 8500) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 107 8480 8500).lo ∧ 100*(frac 107 8480 8500).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x6d04694c489dc9cf,0x70a6830c43c0ee81⟩
 | 1=>⟨0xddaa4ddbf903f34d,0xde82cebfb7ff371e⟩
 | 2=>⟨-0x10502b02a01440,0x1385005edd8509⟩
 | 3=>⟨0x6628f58530a61650,0x6a35c1f065116389⟩
 | 4=>⟨0xd07e4ad1ab85531d,0xd1110f6070623d36⟩
 | 5=>⟨-0x2057c3d8a99076ca8,-0x1f7d563ebc7cd4139⟩
 | _=>⟨0x78ffa58fc0ccf6c5,0x7974d292d0d4faeb⟩
theorem t1_verified : guard false (interval 8500 8520 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 107 8500 8520) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 107 8500 8520).lo ∧ 100*(frac 107 8500 8520).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x6bba84bf488cde67,0x6f5e8865a09483d3⟩
 | 1=>⟨0xddf7a852a21d89ba,0xded0b8b580651cdc⟩
 | 2=>⟨-0x182e272d872b22,0x5fa637872db14⟩
 | 3=>⟨0x64b4c624c47bb32f,0x68c3db564a375b4b⟩
 | 4=>⟨0xd049ec76db6f12fd,0xd0dc503447b6d530⟩
 | 5=>⟨-0x208e2f85e0813f77f,-0x1fd6d39e6491bd241⟩
 | _=>⟨0x7926b276380b13ab,0x797ac70f93f11a34⟩
theorem t2_verified : guard false (interval 8520 8540 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 107 8520 8540) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 107 8520 8540).lo ∧ 100*(frac 107 8520 8540).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x6a6b00df9cd8f0f8,0x6e148ba1ad3ee403⟩
 | 1=>⟨0xde4506c24e25cb86,0xdf1eba7b3a18cf06⟩
 | 2=>⟨-0x21a2e47c3af51c,-0x683b7aec2a2e4⟩
 | 3=>⟨0x633f41690bd752ce,0x6751d13abfd39c1a⟩
 | 4=>⟨0xd0157b5c657093b4,0xd0a7e2bb9620bb5d⟩
 | 5=>⟨-0x20c83c5afda8d3236,-0x20236f41141ccca37⟩
 | _=>⟨0x793493da869a9930,0x797fac8599f63a2a⟩
theorem t3_verified : guard false (interval 8540 8560 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 107 8540 8560) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 107 8540 8560).lo ∧ 100*(frac 107 8540 8560).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x69192f27b023f430,0x6cc8455d86ca26d2⟩
 | 1=>⟨0xde92675ec44bb3b0,0xdf6cb49c4b91a838⟩
 | 2=>⟨-0x28ed5d5986a453,-0x114e554df493c2⟩
 | 3=>⟨0x61c995f27dab5627,0x65df607acb90d735⟩
 | 4=>⟨0xcfe141dc0d74ff04,0xd073bf677f814928⟩
 | 5=>⟨-0x20f8567282ca9f99e,-0x2063339fa80583203⟩
 | _=>⟨0x79010bfc21b0fccd,0x7970afe5eb4ff28a⟩
theorem t4_verified : guard false (interval 8560 8580 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 107 8560 8580) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 107 8560 8580).lo ∧ 100*(frac 107 8560 8580).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x67c5bfee73730c30,0x6b7a54095583790f⟩
 | 1=>⟨0xdedfb9fef6bff5a0,0xdfba9789923ab231⟩
 | 2=>⟨-0x2d0fc4af0f5332,-0x1921267849099c⟩
 | 3=>⟨0x605428b0d1295b91,0x646cecf0be5d5803⟩
 | 4=>⟨0xcfad3ab0bd57dbbe,0xd03fe2a0c8124651⟩
 | 5=>⟨-0x211fe5c5dbcc073e1,-0x20967971c74bbcbb6⟩
 | _=>⟨0x78b0af5aa4e48aaf,0x794b235498591187⟩
theorem t5_verified : guard false (interval 8580 8600 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 107 8580 8600) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 107 8580 8600).lo ∧ 100*(frac 107 8580 8600).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x6670a7364cf80b35,0x6a2d47ea73645f05⟩
 | 1=>⟨0xdf2cc7fab68f4d5c,0xe0086dbaf9d21919⟩
 | 2=>⟨-0x2ec7c0f4cf3443,-0x196eac52e951c0⟩
 | 3=>⟨0x5edeed2644f0427b,0x62fb3f6217ba4674⟩
 | 4=>⟨0xcf793d9e25c782d3,0xd00c7485d6c8fff1⟩
 | 5=>⟨-0x2149bcbf6c117c35c,-0x20b768d19514d1ae2⟩
 | _=>⟨0x7842cb9d6b5be249,0x792e03d4c76610cc⟩
theorem t6_verified : guard false (interval 8600 8620 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 107 8600 8620) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 107 8600 8620).lo ∧ 100*(frac 107 8600 8620).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x6519ca97efd71239,0x68ded7b4e737a650⟩
 | 1=>⟨0xdf79994cebb1a71e,0xe0561d13ebf298fc⟩
 | 2=>⟨-0x2d75e645f48df0,-0x11cb4443cbc22e⟩
 | 3=>⟨0x5d69a275c7560364,0x618a2086480460c3⟩
 | 4=>⟨0xcf4545b46f682fcb,0xcfd91fbd0335ea87⟩
 | 5=>⟨-0x217958683aa07b84d,-0x20d674d848bb22021⟩
 | _=>⟨0x77ba2e050cea65a0,0x78fb7a53a92fb1f0⟩
theorem t7_verified : guard false (interval 8620 8640 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 107 8620 8640) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 107 8620 8640).lo ∧ 100*(frac 107 8620 8640).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B53
