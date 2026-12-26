import SphericalDesigns.JointGrid954.Unique.Data
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private def vx:Array Nat:=#[0x800009184e72a000800009184e72a000,0x80000072663127cf8000006ca0c6b989,0x800000059ef333ef80000005116ddcf0,0x8000000046b3943b800000003c8834d4,0x8000000003794e5e8000000002d2fb41,0x80000000002bb1fb800000000021bb21,0x800000000002259d80000000000192e0,0x8000000000001b0280000000000012cb,0x800000000000015480000000000000e0,0x8000000000000011800000000000000a,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000]
private def vy:Array Nat:=#[0x800009184e72a000800009184e72a000,0x7ffffedfc5ab45f87ffffedf7ee89a78,0x80000023bfc0cdb380000023ae39b799,0x7ffffffb953f5f437ffffffb91fdc4ab,0x800000008c845211800000008bfaa987,0x7fffffffeeabec287fffffffee969c60,0x800000000228528980000000022527ad,0x7fffffffffbc04bd7fffffffffbb8f92,0x8000000000087afd8000000000086a66,0x7ffffffffffef54d7ffffffffffef2fd,0x80000000000021568000000000002103,0x7ffffffffffffbea7ffffffffffffbde,0x80000000000000848000000000000081,0x7ffffffffffffff17fffffffffffffef,0x80000000000000038000000000000001,0x80000000000000007fffffffffffffff]
private theorem sx:steps (X seeds[0]!) vx:=by decide +kernel
private theorem sy:steps (Y seeds[0]!) vy:=by decide +kernel
private theorem t0:testFast seeds[0]!.mass vx vy nums[0]! 0=true:=by decide +kernel
private theorem t1:testFast seeds[0]!.mass vx vy nums[0]! 1=true:=by decide +kernel
private theorem t2:testFast seeds[0]!.mass vx vy nums[0]! 2=true:=by decide +kernel
private theorem t3:testFast seeds[0]!.mass vx vy nums[0]! 3=true:=by decide +kernel
private theorem t4:testFast seeds[0]!.mass vx vy nums[0]! 4=true:=by decide +kernel
private theorem t5:testFast seeds[0]!.mass vx vy nums[0]! 5=true:=by decide +kernel
private theorem t6:testFast seeds[0]!.mass vx vy nums[0]! 6=true:=by decide +kernel
private theorem t7:testFast seeds[0]!.mass vx vy nums[0]! 7=true:=by decide +kernel
private theorem t8:testFast seeds[0]!.mass vx vy nums[0]! 8=true:=by decide +kernel
private theorem t9:testFast seeds[0]!.mass vx vy nums[0]! 9=true:=by decide +kernel
private theorem t10:testFast seeds[0]!.mass vx vy nums[0]! 10=true:=by decide +kernel
private theorem t11:testFast seeds[0]!.mass vx vy nums[0]! 11=true:=by decide +kernel
private theorem t12:testFast seeds[0]!.mass vx vy nums[0]! 12=true:=by decide +kernel
private theorem t13:testFast seeds[0]!.mass vx vy nums[0]! 13=true:=by decide +kernel
private theorem t14:testFast seeds[0]!.mass vx vy nums[0]! 14=true:=by decide +kernel
theorem solution0(k:Fin 15):certified seeds[0]! nums[0]! k=true:=by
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
