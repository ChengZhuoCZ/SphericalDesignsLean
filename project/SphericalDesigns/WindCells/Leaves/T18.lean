import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B18
namespace SphericalDesigns.Mask.Sample.B18
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b180
 | 1=>b181
 | 2=>b182
 | 3=>b183
 | 4=>b184
 | 5=>b185
 | _=>b186
theorem fromOriginal (g:Nat)(hg:g<7):checked 37 g (bs g)=true:=by
 interval_cases g
 · exact b180_check
 · exact b181_check
 · exact b182_check
 · exact b183_check
 · exact b184_check
 · exact b185_check
 · exact b186_check
def t0 : Nat→ZBox
 | 0=>⟨0x1a20afcaa24e02265,0x1a34937b44809d03c⟩
 | 1=>⟨0x4f793868f7f93202,0x505fa75086ef3f81⟩
 | 2=>⟨0x4a0737c310fb1f,0x882dc23ad97196⟩
 | 3=>⟨0x48463f567b2833f54,0x48d83a7f5126a874c⟩
 | 4=>⟨0xdceadc04db28c52c,0xde545c1978108225⟩
 | 5=>⟨-0x2c3ab0a7e5cdeca71,-0x2bd1a177a641ee88a⟩
 | _=>⟨0x1fa2c2ce1f2cc0c8f,0x202a09f63a5c0b843⟩
theorem t0_verified : guard false (interval 2880 2890 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2880 2890) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 37 2880 2890).lo ∧ 100*(frac 37 2880 2890).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x1a12afc8ad22b8fd2,0x1a267cf058529d7cb⟩
 | 1=>⟨0x501cb1ffea4682c9,0x5100f4ad84c2332d⟩
 | 2=>⟨0x29848923cc5057,0x64b02b4cebfadf⟩
 | 3=>⟨0x47dfce76b6faf8e1f,0x4870b948494f1a1e2⟩
 | 4=>⟨0xddec2657ecc4ca7f,0xdf4c9d79e10ac803⟩
 | 5=>⟨-0x2bf3f8741095068b5,-0x2b8d8ce4b2ce61977⟩
 | _=>⟨0x1f492d7e8c98d32c9,0x1fc9bbed326787293⟩
theorem t1_verified : guard false (interval 2890 2900 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2890 2900) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 37 2890 2900).lo ∧ 100*(frac 37 2890 2900).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x1a04c58497893014c,0x1a187cd596256270f⟩
 | 1=>⟨0x50be4b72b4820518,0x51a082425a744f48⟩
 | 2=>⟨0x8a43fcbb5aebf,0x40b25a5befef19⟩
 | 3=>⟨0x477a4db708f7b1e52,0x480a2c908053f29b4⟩
 | 4=>⟨0xdee67e163ea07351,0xe03e5afe35e55895⟩
 | 5=>⟨-0x2badf99f7c79fdca3,-0x2b4a41e1c2e615ccc⟩
 | _=>⟨0x1ef407f9371c69ea4,0x1f6e34d0c156c65e6⟩
theorem t2_verified : guard false (interval 2900 2910 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2900 2910) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 37 2900 2910).lo ∧ 100*(frac 37 2900 2910).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x19f6f0ac9aed6103f,0x1a0a92e5f6c51e4ce⟩
 | 1=>⟨0x515e1caecd91b678,0x523e665e02d7ce06⟩
 | 2=>⟨-0x17f697f9a357fb,0x1cd354b82905d1⟩
 | 3=>⟨0x4715b9bb670ea9182,0x47a49119596bdf865⟩
 | 4=>⟨0xdfda3742bc01a5af,0xe129e2fbc922a6ad⟩
 | 5=>⟨-0x2b6907420e4ca41b2,-0x2b08146c05ca76fcf⟩
 | _=>⟨0x1ea3211efb30081b8,0x1f1746a3c02c5ec32⟩
theorem t3_verified : guard false (interval 2910 2920 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2910 2920) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 37 2910 2920).lo ∧ 100*(frac 37 2910 2920).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x19e930d5a60e43b81,0x19fcbec2b629b09e4⟩
 | 1=>⟨0x51fc3ca6ae9291ad,0x52dab63d874d895d⟩
 | 2=>⟨-0x37b0abaf964699,-0x654aa4430daa3⟩
 | 3=>⟨0x46b20eee69d9562c1,0x473fe3691904c4fc7⟩
 | 4=>⟨0xe0c7a20e4b12ab43,0xe20f7fc5bc82f428⟩
 | 5=>⟨-0x2b256ce7df4f48405,-0x2ac750b6969f99779⟩
 | _=>⟨0x1e5640a2a057a9746,0x1ec4bbffb53bb1e34⟩
theorem t4_verified : guard false (interval 2920 2930 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2920 2930) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 37 2920 2930).lo ∧ 100*(frac 37 2920 2930).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x19db857df06db749d,0x19eefff5ce343e54e⟩
 | 1=>⟨0x5298c12e291acfe8,0x537585ea90bcc092⟩
 | 2=>⟨-0x55f87babbde8f7,-0x28366a001e5679⟩
 | 3=>⟨0x464f49893df9b6a5e,0x46dc1fd2b9027c89f⟩
 | 4=>⟨0xe1af0a876e5919c0,0xe2ef776330bdd96f⟩
 | 5=>⟨-0x2ae36e179c90bf81f,-0x2a883abbfb8c0bdea⟩
 | _=>⟨0x1e0d28239f53705ef,0x1e76592ba45079f05⟩
theorem t5_verified : guard false (interval 2930 2940 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2930 2940) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 37 2930 2940).lo ∧ 100*(frac 37 2930 2940).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x19cdee0fad1b7740e,0x19e155f4950d2751d⟩
 | 1=>⟨0x5333bedc580b26eb,0x540ee81fa8639eb1⟩
 | 2=>⟨-0x7248356923c8fe,-0x484daf14eadfd1⟩
 | 3=>⟨0x45ed659bc476b441a,0x4679427df0f4e7b6d⟩
 | 4=>⟨0xe290b85a82c64bef,0xe3ca0b566f742fb4⟩
 | 5=>⟨-0x2aa345f0765120fd2,-0x2a4b0de820a92ced5⟩
 | _=>⟨0x1dc7944b142ee79d4,0x1e2bdd35c63480772⟩
theorem t6_verified : guard false (interval 2940 2950 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2940 2950) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 37 2940 2950).lo ∧ 100*(frac 37 2940 2950).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x19c066f8f3413fbc4,0x19d3c0227ae0737b5⟩
 | 1=>⟨0x53cd48f331bcd4bc,0x54a7229cbd492893⟩
 | 2=>⟨-0x8c9b927b507fad,-0x6622a61984cdea⟩
 | 3=>⟨0x458c3d4e97c182179,0x4617476f6596ddd68⟩
 | 4=>⟨0xe36ceea3c4b207d0,0xe4a03f41510fa60c⟩
 | 5=>⟨-0x2a65270c3d3b72f3d,-0x2a0fa1f49fc2ab3d9⟩
 | _=>⟨0x1d84c361039b55b7c,0x1de5030e4e3c141cc⟩
theorem t7_verified : guard false (interval 2950 2960 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2950 2960) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 37 2950 2960).lo ∧ 100*(frac 37 2950 2960).hi≤129*s:=by decide +kernel
def t8 : Nat→ZBox
 | 0=>⟨0x19b2e830825b67fcc,0x19c63dd3c75f482d8⟩
 | 1=>⟨0x5465714cbcfcffc4,0x553ec7a6cf2e2ca1⟩
 | 2=>⟨-0xa5bdbd061729a9,-0x814ccdeb86044a⟩
 | 3=>⟨0x452b751ecffed208c,0x45b62a90a737aef4a⟩
 | 4=>⟨0xe443ebce86f72e9d,0xe5743c059a9e8701⟩
 | 5=>⟨-0x2a293a7bef1a76e2c,-0x29d52ee8c957955f4⟩
 | _=>⟨0x1d43514c7f914f96d,0x1da18297b1d9a27cc⟩
theorem t8_verified : guard false (interval 2960 2970 net) t8=true:=by decide +kernel
theorem t8_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2960 2970) (bs g)) allowance=t8 g:=by interval_cases g <;>decide +kernel
theorem t8_radius : -129*s≤100*(frac 37 2960 2970).lo ∧ 100*(frac 37 2960 2970).hi≤129*s:=by decide +kernel
def t9 : Nat→ZBox
 | 0=>⟨0x19a57b8d618fa9f54,0x19b8d8b14808a6a17⟩
 | 1=>⟨0x54fb8e7c964025e9,0x55d528773ac5fa91⟩
 | 2=>⟨-0xbbd2aae54ae8ef,-0x97a4812c34d872⟩
 | 3=>⟨0x44cb8397d68835cb3,0x4556614f183ee51f7⟩
 | 4=>⟨0xe51327877b5e5623,0xe64366b7c38e1d59⟩
 | 5=>⟨-0x29f0f9c9cba4e0081,-0x299d12b9d5dd35f0a⟩
 | _=>⟨0x1d04adbf7cfe68714,0x1d62b6ef3fe9a9249⟩
theorem t9_verified : guard false (interval 2970 2980 net) t9=true:=by decide +kernel
theorem t9_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2970 2980) (bs g)) allowance=t9 g:=by interval_cases g <;>decide +kernel
theorem t9_radius : -129*s≤100*(frac 37 2970 2980).lo ∧ 100*(frac 37 2970 2980).hi≤129*s:=by decide +kernel
def t10 : Nat→ZBox
 | 0=>⟨0x1998202e0100c107a,0x19ab88365bf53eb78⟩
 | 1=>⟨0x55903a4a56993ac1,0x566a54e7b185ce1d⟩
 | 2=>⟨-0xce9c385016e343,-0xaa0447c04035ce⟩
 | 3=>⟨0x446c63ef94127db42,0x44f78e677ca204959⟩
 | 4=>⟨0xe5dce558c532c8bd,0xe70df8043e1859e5⟩
 | 5=>⟨-0x29bb932f85e36e772,-0x296760e27e4f79102⟩
 | _=>⟨0x1cc8830eea3b09787,0x1d2706d00a8b1135c⟩
theorem t10_verified : guard false (interval 2980 2990 net) t10=true:=by decide +kernel
theorem t10_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2980 2990) (bs g)) allowance=t10 g:=by interval_cases g <;>decide +kernel
theorem t10_radius : -129*s≤100*(frac 37 2980 2990).lo ∧ 100*(frac 37 2980 2990).hi≤129*s:=by decide +kernel
def t11 : Nat→ZBox
 | 0=>⟨0x198ad54f9ff25c53c,0x199e48b0ea1f8b990⟩
 | 1=>⟨0x5623b54707c142aa,0x56fe58654a7a8bfc⟩
 | 2=>⟨-0xdddc21f7b8537b,-0xb8addc7677ab1d⟩
 | 3=>⟨0x440e122812db9e732,0x44998bb9c7b600c26⟩
 | 4=>⟨0xe6a218696d1492db,0xe7d41996c55fe11c⟩
 | 5=>⟨-0x2988b7da2e132e9fe,-0x29342a3274caedf77⟩
 | _=>⟨0x1c8e8a344324fa100,0x1cedae826fb896874⟩
theorem t11_verified : guard false (interval 2990 3000 net) t11=true:=by decide +kernel
theorem t11_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 2990 3000) (bs g)) allowance=t11 g:=by interval_cases g <;>decide +kernel
theorem t11_radius : -129*s≤100*(frac 37 2990 3000).lo ∧ 100*(frac 37 2990 3000).hi≤129*s:=by decide +kernel
def t12 : Nat→ZBox
 | 0=>⟨0x197d9a205d530cae5,0x19911954e4bb64b57⟩
 | 1=>⟨0x56b60a491a54d82f,0x57913dd8487832f6⟩
 | 2=>⟨-0xe96b21263af4f5,-0xc378f866e3c84e⟩
 | 3=>⟨0x43b08a05b133c3053,0x443c5511404cf5775⟩
 | 4=>⟨0xe762e900f1d03e46,0xe895f40147dba2e7⟩
 | 5=>⟨-0x29586e35c4eb617d2,-0x290374bf61c329a5d⟩
 | _=>⟨0x1c5678a2d42350cf6,0x1cb663df209ab7c1a⟩
theorem t12_verified : guard false (interval 3000 3010 net) t12=true:=by decide +kernel
theorem t12_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 3000 3010) (bs g)) allowance=t12 g:=by interval_cases g <;>decide +kernel
theorem t12_radius : -129*s≤100*(frac 37 3000 3010).lo ∧ 100*(frac 37 3000 3010).hi≤129*s:=by decide +kernel
def t13 : Nat→ZBox
 | 0=>⟨0x19706dce009ec24e2,0x1983f9553fcd55157⟩
 | 1=>⟨0x574742add742f029,0x58230eb23d21d232⟩
 | 2=>⟨-0xf1333e9187b075,-0xca4e61b9c33321⟩
 | 3=>⟨0x4353c75a2f67175f0,0x43dfe644e887882dc⟩
 | 4=>⟨0xe81f7aec7dca221d,0xe953ab739b8d11e4⟩
 | 5=>⟨-0x292ab47898b3ee602,-0x28d53e3cbd45c41de⟩
 | _=>⟨0x1c2005e2eff8d2e90,0x1c80dea2b3198700f⟩
theorem t13_verified : guard false (interval 3010 3020 net) t13=true:=by decide +kernel
theorem t13_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 3010 3020) (bs g)) allowance=t13 g:=by interval_cases g <;>decide +kernel
theorem t13_radius : -129*s≤100*(frac 37 3010 3020).lo ∧ 100*(frac 37 3010 3020).hi≤129*s:=by decide +kernel
def t14 : Nat→ZBox
 | 0=>⟨0x19634f88886d4012d,0x1976e7e6926fd979b⟩
 | 1=>⟨0x57d76665763fa2b6,0x58b3d2fa760df561⟩
 | 2=>⟨-0xf52f951e7d481b,-0xcd27ab0a876b90⟩
 | 3=>⟨0x42f7c60b3511d9661,0x43843b3e45c0569ed⟩
 | 4=>⟨0xe8d7edaee23a5282,0xea0d5ff1e4c04940⟩
 | 5=>⟨-0x28ff810dbd974143f,-0x28a97c5a1b5921c5b⟩
 | _=>⟨0x1beaec5990ace54c1,0x1c4cdb07e19aabb5a⟩
theorem t14_verified : guard false (interval 3020 3030 net) t14=true:=by decide +kernel
theorem t14_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 3020 3030) (bs g)) allowance=t14 g:=by interval_cases g <;>decide +kernel
theorem t14_radius : -129*s≤100*(frac 37 3020 3030).lo ∧ 100*(frac 37 3020 3030).hi≤129*s:=by decide +kernel
def t15 : Nat→ZBox
 | 0=>⟨0x19563e84933d4f1b5,0x1969e4419728e57a8⟩
 | 1=>⟨0x58667c030bec9bc1,0x59439167c8b02355⟩
 | 2=>⟨-0xf56bd6cb75d977,-0xcc0eb372c4ffa6⟩
 | 3=>⟨0x429c821851bf6aa10,0x43294fffaf77b062c⟩
 | 4=>⟨0xe98c5cb9e528399c,0xeac32d943ab6680b⟩
 | 5=>⟨-0x28d6c313748d55fd1,-0x28801d35507011baf⟩
 | _=>⟨0x1bb6e9f979db17996,0x1c1a18944d2a02b05⟩
theorem t15_verified : guard false (interval 3030 3040 net) t15=true:=by decide +kernel
theorem t15_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 37 3030 3040) (bs g)) allowance=t15 g:=by interval_cases g <;>decide +kernel
theorem t15_radius : -129*s≤100*(frac 37 3030 3040).lo ∧ 100*(frac 37 3030 3040).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B18
