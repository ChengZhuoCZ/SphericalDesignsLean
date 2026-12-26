import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B23
namespace SphericalDesigns.Mask.Sample.B23
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b230
 | 1=>b231
 | 2=>b232
 | 3=>b233
 | 4=>b234
 | 5=>b235
 | _=>b236
theorem fromOriginal (g:Nat)(hg:g<7):checked 47 g (bs g)=true:=by
 interval_cases g
 · exact b230_check
 · exact b231_check
 · exact b232_check
 · exact b233_check
 · exact b234_check
 · exact b235_check
 · exact b236_check
def t0 : Nat→ZBox
 | 0=>⟨0x16514fd0a4ff9c1e9,0x166d9bef5aa9c619d⟩
 | 1=>⟨0x75b75a89238b3ed2,0x76b64b19bd3dce0b⟩
 | 2=>⟨0x1d899cdd6a4472,0x4bb96a09cfe0dc⟩
 | 3=>⟨0x3035e518a5d46db39,0x30cd2646b6e0dcd6f⟩
 | 4=>⟨0x10023a6a05647db9e,0x10070fe57c8f1cbb6⟩
 | 5=>⟨-0x2126f6974edfd146b,-0x20f04a421d6eada03⟩
 | _=>⟨0x127a80449ec580f6c,0x12c19ad8d9cf75639⟩
theorem t0_verified : guard false (interval 3680 3700 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 47 3680 3700) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 47 3680 3700).lo ∧ 100*(frac 47 3680 3700).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x163c3b7c9c19a791c,0x16587a662b3d7422c⟩
 | 1=>⟨0x767606ba5ab18d31,0x7772d8f054b472d8⟩
 | 2=>⟨0x3e668072982784,0x626f9db093e24c⟩
 | 3=>⟨0x2fc62da3932cea10d,0x305bf70bd9a5a1225⟩
 | 4=>⟨0x1005e2b0c768e0b48,0x100a4d85329df4dc1⟩
 | 5=>⟨-0x2103fae5915ef0c34,-0x20ce105609fcc4727⟩
 | _=>⟨0x124789982c53ea26d,0x128e3da6888e6836b⟩
theorem t1_verified : guard false (interval 3700 3720 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 47 3700 3720) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 47 3700 3720).lo ∧ 100*(frac 47 3700 3720).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x16273dc0a34bf5eaa,0x16436f48c6a7343d9⟩
 | 1=>⟨0x7732a43cfc12f051,0x782d58c05afd32f4⟩
 | 2=>⟨0x5994b594d7ff8b,0x73548b32753984⟩
 | 3=>⟨0x2f57d991c9ecbc385,0x2fec2ecb899f74dd5⟩
 | 4=>⟨0x10093a2aaf216128b,0x100d3bed858cb63ea⟩
 | 5=>⟨-0x20e00cc3fe9d98895,-0x20aa7781b7714b960⟩
 | _=>⟨0x121434498b48e82f8,0x125a4cc3bc094fdaf⟩
theorem t2_verified : guard false (interval 3720 3740 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 47 3720 3740) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 47 3720 3740).lo ∧ 100*(frac 47 3720 3740).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x161254b8ef6ec1d62,0x162e7b61559a6ce05⟩
 | 1=>⟨0x77ed2f2d9017e319,0x78e607cf3d46f820⟩
 | 2=>⟨0x6de3e29d490bb7,0x7e1e45c7f85dee⟩
 | 3=>⟨0x2eeabcc038081a459,0x2f7dc928929be9b47⟩
 | 4=>⟨0x100c41973f9d62b56,0x100fe564c30a8469e⟩
 | 5=>⟨-0x20ba858f837e48bc0,-0x2084ac5c27f7e0e38⟩
 | _=>⟨0x11e0f744d6abb1be0,0x12264ffb05255d3d9⟩
theorem t3_verified : guard false (interval 3740 3760 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 47 3740 3760) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 47 3740 3760).lo ∧ 100*(frac 47 3740 3760).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x15fd76828be4fb22c,0x16199fd8efc3c259c⟩
 | 1=>⟨0x78a5a95c4b3608bd,0x799dcef398aadc90⟩
 | 2=>⟨0x7a9a2426dc5bc1,0x858af4c49434ce⟩
 | 3=>⟨0x2e7e3aea0719712d3,0x2f10c2bab1187c5f4⟩
 | 4=>⟨0x100efa77f14459480,0x10126cb56c5bf4eda⟩
 | 5=>⟨-0x2092dc66e639dbb56,-0x205b2c95e42d8502a⟩
 | _=>⟨0x11adfea9cc83dd78c,0x11f2de11cee75fb0b⟩
theorem t4_verified : guard false (interval 3760 3780 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 47 3760 3780) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 47 3760 3780).lo ∧ 100*(frac 47 3760 3780).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x15e8b22dfffc95a48,0x1604ecf7d46681339⟩
 | 1=>⟨0x795afa1521d51c8a,0x7a5396d24f746459⟩
 | 2=>⟨0x791bebb39dc9a7,0x850cb03dbab642⟩
 | 3=>⟨0x2e1314552e91ea726,0x2ea5db05b5a3c33e5⟩
 | 4=>⟨0x10113d0d635982563,0x1014a9e8f3969ae18⟩
 | 5=>⟨-0x206a1d3cdd0e91fa5,-0x202f0dc7ddbc57ecc⟩
 | _=>⟨0x117c32ca20065bbc0,0x11c15caaf4eb06bd2⟩
theorem t5_verified : guard false (interval 3780 3800 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 47 3780 3800) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 47 3780 3800).lo ∧ 100*(frac 47 3780 3800).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x15d4092790b56905b,0x15f0597db9d6ec5d4⟩
 | 1=>⟨0x7a0e14ab22756662,0x7b0772cf967c1231⟩
 | 2=>⟨0x6b5be7aec13134,0x7d0be68898b7c6⟩
 | 3=>⟨0x2da946aa4a51273ba,0x2e3c777f24094dad7⟩
 | 4=>⟨0x10132e34db9ee8efc,0x1016a0d15d713d388⟩
 | 5=>⟨-0x203f36d0d5d624838,-0x20004e0caf4dd4e37⟩
 | _=>⟨0x114c142a49d91a9eb,0x1191fef0d3e78c248⟩
theorem t6_verified : guard false (interval 3800 3820 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 47 3800 3820) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 47 3800 3820).lo ∧ 100*(frac 47 3800 3820).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x15bf7d1485884647a,0x15dbe3f3d1d874fbc⟩
 | 1=>⟨0x7abf4a7290669b16,0x7bb97a03e02a580a⟩
 | 2=>⟨0x56785efb0355cf,0x72d403c351b0f5⟩
 | 3=>⟨0x2d40cfddc5531ff12,0x2dd46cb12638323a9⟩
 | 4=>⟨0x1014daa8db4e3772f,0x1018557e2ecd2cded⟩
 | 5=>⟨-0x2011eca7ee8d0604e,-0x1fcf1ae70ae15a2ca⟩
 | _=>⟨0x111e25028e0e63cbe,0x116520e1a94b524e7⟩
theorem t7_verified : guard false (interval 3820 3840 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 47 3820 3840) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 47 3820 3840).lo ∧ 100*(frac 47 3820 3840).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B23
