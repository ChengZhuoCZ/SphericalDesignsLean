import SphericalDesigns.WindCells.Positions
import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Charts.B44
namespace SphericalDesigns.Mask.Sample.B44
open SphereCert.Support Coefficients.Chart
set_option maxRecDepth 20000
set_option maxHeartbeats 0
def bs : Nat→List ZBox
 | 0=>b440
 | 1=>b441
 | 2=>b442
 | 3=>b443
 | 4=>b444
 | 5=>b445
 | _=>b446
theorem fromOriginal (g:Nat)(hg:g<7):checked 89 g (bs g)=true:=by
 interval_cases g
 · exact b440_check
 · exact b441_check
 · exact b442_check
 · exact b443_check
 · exact b444_check
 · exact b445_check
 · exact b446_check
def t0 : Nat→ZBox
 | 0=>⟨0xb91d92e6c212b26c,0xbc24abbb10bfcaa8⟩
 | 1=>⟨0xc603caa3e3c2c0db,0xc7261386198db455⟩
 | 2=>⟨-0x50b7711cdaf9d,0x23747b6d2621e4⟩
 | 3=>⟨0xd0d001cd9b22d5dd,0xd6287426c406ba96⟩
 | 4=>⟨0xe0a285191bd512fd,0xe16a0af09e0b6007⟩
 | 5=>⟨-0x17592960681b8ca5e,-0x172209b8e5843ec6c⟩
 | _=>⟨0x8b4378fd5c843889,0x8d4a53b498cc7f0d⟩
theorem t0_verified : guard false (interval 7040 7080 net) t0=true:=by decide +kernel
theorem t0_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 89 7040 7080) (bs g)) allowance=t0 g:=by interval_cases g <;>decide +kernel
theorem t0_radius : -129*s≤100*(frac 89 7040 7080).lo ∧ 100*(frac 89 7040 7080).hi≤129*s:=by decide +kernel
def t1 : Nat→ZBox
 | 0=>⟨0xb73e7d46850d0a44,0xba49371efffdcda1⟩
 | 1=>⟨0xc6b735942b10c737,0xc7d8a3fe1d9365eb⟩
 | 2=>⟨0x16ce4028865288,0x2e13c35a4e5706⟩
 | 3=>⟨0xcd868e044bdde0f4,0xd2da57e1007dea5c⟩
 | 4=>⟨0xe026f172ba3f5e26,0xe0ef55df96a085cf⟩
 | 5=>⟨-0x177163a8969b86b06,-0x17390dd7b366abd0e⟩
 | _=>⟨0x8a222acbbba827a0,0x8c17bfa46f461164⟩
theorem t1_verified : guard false (interval 7080 7120 net) t1=true:=by decide +kernel
theorem t1_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 89 7080 7120) (bs g)) allowance=t1 g:=by interval_cases g <;>decide +kernel
theorem t1_radius : -129*s≤100*(frac 89 7080 7120).lo ∧ 100*(frac 89 7080 7120).hi≤129*s:=by decide +kernel
def t2 : Nat→ZBox
 | 0=>⟨0xb55b1fa27ea4017d,0xb86bb610f732674a⟩
 | 1=>⟨0xc7691a46da03ea77,0xc88a8cea4633f209⟩
 | 2=>⟨0x2444c9cb9800f5,0x33932103a2e540⟩
 | 3=>⟨0xca402354ad352175,0xcf9424e1c25c636b⟩
 | 4=>⟨0xdfaaeab7ffefc7e2,0xe0745f119440bf80⟩
 | 5=>⟨-0x179a4023b24fc390c,-0x175a2f8041b5ea5af⟩
 | _=>⟨0x88fe666020cd491e,0x8adf7eada3a8314a⟩
theorem t2_verified : guard false (interval 7120 7160 net) t2=true:=by decide +kernel
theorem t2_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 89 7120 7160) (bs g)) allowance=t2 g:=by interval_cases g <;>decide +kernel
theorem t2_radius : -129*s≤100*(frac 89 7120 7160).lo ∧ 100*(frac 89 7120 7160).hi≤129*s:=by decide +kernel
def t3 : Nat→ZBox
 | 0=>⟨0xb37446e8b238a734,0xb68ce793693535f4⟩
 | 1=>⟨0xc818bc47bc936618,0xc93b2fced068b7b1⟩
 | 2=>⟨0x1014059bdb1854,0x2bf7fbe9b742f4⟩
 | 3=>⟨0xc6ff8de934af85cd,0xcc58311fbbe96186⟩
 | 4=>⟨0xdf2ed03d0c5e01d5,0xdff95d968c1dbd8e⟩
 | 5=>⟨-0x17c8b6d77cc491267,-0x177e27687faa18fc7⟩
 | _=>⟨0x8803346891abd03f,0x89ed0484875d1301⟩
theorem t3_verified : guard false (interval 7160 7200 net) t3=true:=by decide +kernel
theorem t3_bands (g:Nat)(hg:g<7):pad (hornerBox s (frac 89 7160 7200) (bs g)) allowance=t3 g:=by interval_cases g <;>decide +kernel
theorem t3_radius : -129*s≤100*(frac 89 7160 7200).lo ∧ 100*(frac 89 7160 7200).hi≤129*s:=by decide +kernel
end SphericalDesigns.Mask.Sample.B44
