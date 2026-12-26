import SphericalDesigns.JointGrid954.Unique.Data
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private def vx:Array Nat:=#[0x800009184e72a000800009184e72a000,0x8000001470657aa37fffffd7218f3818,0x80000000b7a5db007fffffffa427c988,0x80000000019cb61b7ffffffffcc6c34a,0x80000000000e7c467ffffffffff8c172,0x800000000000208e7fffffffffffbee8,0x80000000000001257fffffffffffff6d,0x80000000000000037ffffffffffffffa,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff]
private def vy:Array Nat:=#[0x800009184e72a000800009184e72a000,0x80000073df6f82588000002a7618ae1d,0x80000005c442825880000000c63ce6fd,0x800000004978108080000000039d81eb,0x8000000003a8054d800000000010e0e3,0x80000000002e953b8000000000004ecc,0x800000000002517c800000000000016f,0x8000000000001d8a8000000000000006,0x80000000000001798000000000000000,0x80000000000000138000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000]
private theorem sx:steps (X seeds[12]!) vx:=by decide +kernel
private theorem sy:steps (Y seeds[12]!) vy:=by decide +kernel
private theorem t0:testFast seeds[12]!.mass vx vy nums[12]! 0=true:=by decide +kernel
private theorem t1:testFast seeds[12]!.mass vx vy nums[12]! 1=true:=by decide +kernel
private theorem t2:testFast seeds[12]!.mass vx vy nums[12]! 2=true:=by decide +kernel
private theorem t3:testFast seeds[12]!.mass vx vy nums[12]! 3=true:=by decide +kernel
private theorem t4:testFast seeds[12]!.mass vx vy nums[12]! 4=true:=by decide +kernel
private theorem t5:testFast seeds[12]!.mass vx vy nums[12]! 5=true:=by decide +kernel
private theorem t6:testFast seeds[12]!.mass vx vy nums[12]! 6=true:=by decide +kernel
private theorem t7:testFast seeds[12]!.mass vx vy nums[12]! 7=true:=by decide +kernel
private theorem t8:testFast seeds[12]!.mass vx vy nums[12]! 8=true:=by decide +kernel
private theorem t9:testFast seeds[12]!.mass vx vy nums[12]! 9=true:=by decide +kernel
private theorem t10:testFast seeds[12]!.mass vx vy nums[12]! 10=true:=by decide +kernel
private theorem t11:testFast seeds[12]!.mass vx vy nums[12]! 11=true:=by decide +kernel
private theorem t12:testFast seeds[12]!.mass vx vy nums[12]! 12=true:=by decide +kernel
private theorem t13:testFast seeds[12]!.mass vx vy nums[12]! 13=true:=by decide +kernel
private theorem t14:testFast seeds[12]!.mass vx vy nums[12]! 14=true:=by decide +kernel
theorem solution12(k:Fin 15):certified seeds[12]! nums[12]! k=true:=by
 apply by_fast _ vx vy _ sx sy
 by_cases q0:k.val=0
 · have c:k=0:=Fin.ext q0;subst k;exact t0
 by_cases q1:k.val=1
 · have c:k=1:=Fin.ext q1;subst k;exact t1
 by_cases q2:k.val=2
 · have c:k=2:=Fin.ext q2;subst k;exact t2
 by_cases q3:k.val=3
 · have c:k=3:=Fin.ext q3;subst k;exact t3
 by_cases q4:k.val=4
 · have c:k=4:=Fin.ext q4;subst k;exact t4
 by_cases q5:k.val=5
 · have c:k=5:=Fin.ext q5;subst k;exact t5
 by_cases q6:k.val=6
 · have c:k=6:=Fin.ext q6;subst k;exact t6
 by_cases q7:k.val=7
 · have c:k=7:=Fin.ext q7;subst k;exact t7
 by_cases q8:k.val=8
 · have c:k=8:=Fin.ext q8;subst k;exact t8
 by_cases q9:k.val=9
 · have c:k=9:=Fin.ext q9;subst k;exact t9
 by_cases q10:k.val=10
 · have c:k=10:=Fin.ext q10;subst k;exact t10
 by_cases q11:k.val=11
 · have c:k=11:=Fin.ext q11;subst k;exact t11
 by_cases q12:k.val=12
 · have c:k=12:=Fin.ext q12;subst k;exact t12
 by_cases q13:k.val=13
 · have c:k=13:=Fin.ext q13;subst k;exact t13
 have c:k=14:=Fin.ext (by omega);subst k;exact t14
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
