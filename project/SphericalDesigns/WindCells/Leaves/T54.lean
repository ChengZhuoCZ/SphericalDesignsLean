import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B54
namespace SphericalDesigns.Mask.Sample.B54
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b540
 | 1=>b541
 | 2=>b542
 | 3=>b543
 | 4=>b544
 | 5=>b545
 | _=>b546
theorem fromOriginal (g:Nat)(hg:g<7):checked 109 g (bs g)=true:=by
 interval_cases g
 · exact b540_check
 · exact b541_check
 · exact b542_check
 · exact b543_check
 · exact b544_check
 · exact b545_check
 · exact b546_check
def t0 : Nat→ZBox
 | 0=>⟨0x63b5b564f746d85c,0x67a76cb144aefa28⟩
 | 1=>⟨0xdfc6d1c46aca838d,0xe0a1cc361619c197⟩
 | 2=>⟨-0x2c192ee9c0ca9b,-0x8508ec1fe5c6a⟩
 | 3=>⟨0x5bef5afe7c1b7a1f,0x602222e523d7257e⟩
 | 4=>⟨0xcf11f4bcae0db669,0xcfa57a5aef376be1⟩
 | 5=>⟨-0x21f42168b613819da,-0x207beb4fd168fe084⟩
 | _=>⟨0x77538c28ceacc755,0x791bfeea40667d10⟩
theorem t0_verified : guard false (interval 8640 8660 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 109 8640 8660) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 109 8640 8660).lo ∧ 100*(frac 109 8640 8660).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0x625fac6af1f48728,0x6651617cbad9f36d⟩
 | 1=>⟨0xe013c577aaa073cd,0xe0ee5ec04032e593⟩
 | 2=>⟨-0x23c98c25595e1b,-0x1a420cf8b8af1⟩
 | 3=>⟨0x5a7bf69ed8dec36f,0x5eaf3cf75099cdbc⟩
 | 4=>⟨0xcede23ce74f12ee9,0xcf71f57561b19bb6⟩
 | 5=>⟨-0x222aa56e3111d48c9,-0x20bef63af1a92005c⟩
 | _=>⟨0x76ea12546f9e465d,0x788defba7aacf276⟩
theorem t1_verified : guard false (interval 8660 8680 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 109 8660 8680) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 109 8660 8680).lo ∧ 100*(frac 109 8660 8680).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0x61065c383453cba6,0x64f927a16dd9a851⟩
 | 1=>⟨0xe06061c65d73e45c,0xe13aaaf106b485fb⟩
 | 2=>⟨-0x19741bc71601a2,0x7614664aee168⟩
 | 3=>⟨0x59074568897e082a,0x5d3c073aa259d086⟩
 | 4=>⟨0xceaa3ecd27d7dafd,0xcf3e6e49b813b9b0⟩
 | 5=>⟨-0x2277470aaab5b9801,-0x211014786971bae54⟩
 | _=>⟨0x767fe8ace89b02a5,0x77f9997bb4804a71⟩
theorem t2_verified : guard false (interval 8680 8700 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 109 8680 8700) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 109 8680 8700).lo ∧ 100*(frac 109 8680 8700).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0x5fa1d848089850ff,0x639eb95b296dacbf⟩
 | 1=>⟨0xe0aca3aa8536bb6e,0xe18714025e8754b6⟩
 | 2=>⟨-0xdf0c5d10e681a,0x12b20afd4fbb05⟩
 | 3=>⟨0x578c562314a27d54,0x5bc878b2ec66c875⟩
 | 4=>⟨0xce763bfa4cc1b8df,0xcf0ae67eede372ff⟩
 | 5=>⟨-0x22fdc70a861b94eda,-0x2173db41bdc65accc⟩
 | _=>⟨0x7604b399f352ecaf,0x776939018682ae09⟩
theorem t3_verified : guard false (interval 8700 8720 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 109 8700 8720) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 109 8700 8720).lo ∧ 100*(frac 109 8700 8720).hi≤129*s:=by decide +kernel
def t4 : Nat→ZBox
 | 0=>⟨0x5e36d36b6f7845a5,0x623f66c74e86150a⟩
 | 1=>⟨0xe0f88f1c1c10d70a,0xe1d3364f8af3b241⟩
 | 2=>⟨-0x234fe18315508,0x1d4387055e92b0⟩
 | 3=>⟨0x560d5d10fe8796ab,0x5a52266f803c0928⟩
 | 4=>⟨0xce4237f2a628c85a,0xced753d9ddee041f⟩
 | 5=>⟨-0x23a020cfe737a80bc,-0x21f0a13e07d2fa0b9⟩
 | _=>⟨0x759bf8bdcad6e6b9,0x76e3d9e5f91b5316⟩
theorem t4_verified : guard false (interval 8720 8740 net) t4=true:=by decide +kernel
theorem t4_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 109 8720 8740) (bs g)) allowance=t4 g:=by interval_cases g <;>decide +kernel
theorem t4_radius : -129*s≤100*(frac 109 8720 8740).lo ∧ 100*(frac 109 8720 8740).hi≤129*s:=by decide +kernel
def t5 : Nat→ZBox
 | 0=>⟨0x5cc4d2b5b1e2673a,0x60da9327832fcb7e⟩
 | 1=>⟨0xe144278a6c27212b,0xe21f1891f821cf1b⟩
 | 2=>⟨0x87a681fc4737a,0x25fe23f9fc07fb⟩
 | 3=>⟨0x5489c455eab290d0,0x58d861c721ae43d9⟩
 | 4=>⟨0xce0e4229ec5592a9,0xcea3c34b9f06679f⟩
 | 5=>⟨-0x245a3138fbd606e89,-0x228487deb97f4f02a⟩
 | _=>⟨0x754f63506ad1866d,0x76757d5a91649076⟩
theorem t5_verified : guard false (interval 8740 8760 net) t5=true:=by decide +kernel
theorem t5_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 109 8740 8760) (bs g)) allowance=t5 g:=by interval_cases g <;>decide +kernel
theorem t5_radius : -129*s≤100*(frac 109 8740 8760).lo ∧ 100*(frac 109 8740 8760).hi≤129*s:=by decide +kernel
def t6 : Nat→ZBox
 | 0=>⟨0x5b4adb92a81740c5,0x5f77f9af318c02c1⟩
 | 1=>⟨0xe18f2ec8295760fb,0xe26aec98fe603d36⟩
 | 2=>⟨0xe2b2661a5dc34,0x2dd89c6ee1c860⟩
 | 3=>⟨0x5300aecf6aa29fb0,0x576007888c3e3484⟩
 | 4=>⟨0xcdda4e33347489c5,0xce70639d28bf7092⟩
 | 5=>⟨-0x252c2b10592a690c6,-0x230d4e910654d97cc⟩
 | _=>⟨0x75159e6a244b69d9,0x764ccca67e90cb40⟩
theorem t6_verified : guard false (interval 8760 8780 net) t6=true:=by decide +kernel
theorem t6_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 109 8760 8780) (bs g)) allowance=t6 g:=by interval_cases g <;>decide +kernel
theorem t6_radius : -129*s≤100*(frac 109 8760 8780).lo ∧ 100*(frac 109 8760 8780).hi≤129*s:=by decide +kernel
def t7 : Nat→ZBox
 | 0=>⟨0x59c82e6fd7b17d0b,0x5e0f8418be47e99a⟩
 | 1=>⟨0xe1da132da5786efe,0xe2b6bb9f8e885edd⟩
 | 2=>⟨0x1039157f3c7f9b,0x3348b7f4dc8de8⟩
 | 3=>⟨0x5171769ac40815df,0x55e40aecfc37f2d0⟩
 | 4=>⟨0xcda676e4b46829a4,0xce3d3b63109df6c8⟩
 | 5=>⟨-0x2610697addbfc8d58,-0x23a7880e6577b3c2e⟩
 | _=>⟨0x74f68514af87edbf,0x7648ea3a13dcb53a⟩
theorem t7_verified : guard false (interval 8780 8800 net) t7=true:=by decide +kernel
theorem t7_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 109 8780 8800) (bs g)) allowance=t7 g:=by interval_cases g <;>decide +kernel
theorem t7_radius : -129*s≤100*(frac 109 8780 8800).lo ∧ 100*(frac 109 8780 8800).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B54
