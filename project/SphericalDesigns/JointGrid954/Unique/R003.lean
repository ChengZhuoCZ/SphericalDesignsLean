import SphericalDesigns.JointGrid954.Unique.Data
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private def vx:Array Nat:=#[0x800009184e72a000800009184e72a000,0x7fffffaac8745f717fffffa3a97010be,0x80000003a97ae169800000031e753be5,0x7fffffffe2c6af2d7fffffffdad20f88,0x80000000017978a5800000000111d1b9,0x7ffffffffff5fa657ffffffffff107a7,0x80000000000097fd8000000000005de6,0x7ffffffffffffc917ffffffffffff9f8,0x800000000000003e8000000000000020,0x7fffffffffffffff7ffffffffffffffd,0x80000000000000018000000000000000,0x80000000000000007fffffffffffffff,0x80000000000000018000000000000000,0x80000000000000007fffffffffffffff,0x80000000000000018000000000000000,0x80000000000000007fffffffffffffff]
private def vy:Array Nat:=#[0x800009184e72a000800009184e72a000,0x8000018e00977d158000017ecebd7363,0x8000004408e803178000003ef06c86da,0x8000000ba1420c548000000a591e270c,0x80000001fcef3e0b80000001b38dbbe8,0x8000000056ff642a80000000479c8369,0x800000000edf1647800000000bc62205,0x80000000028ac93d8000000001ef9145,0x80000000006f3eef8000000000517a80,0x800000000013043680000000000d6571,0x800000000003402d80000000000233d9,0x8000000000008e418000000000005cb4,0x80000000000018528000000000000f3d,0x80000000000004298000000000000281,0x80000000000000b78000000000000069,0x80000000000000208000000000000011]
private theorem sx:steps (X seeds[3]!) vx:=by decide +kernel
private theorem sy:steps (Y seeds[3]!) vy:=by decide +kernel
private theorem t0:testFast seeds[3]!.mass vx vy nums[3]! 0=true:=by decide +kernel
private theorem t1:testFast seeds[3]!.mass vx vy nums[3]! 1=true:=by decide +kernel
private theorem t2:testFast seeds[3]!.mass vx vy nums[3]! 2=true:=by decide +kernel
private theorem t3:testFast seeds[3]!.mass vx vy nums[3]! 3=true:=by decide +kernel
private theorem t4:testFast seeds[3]!.mass vx vy nums[3]! 4=true:=by decide +kernel
private theorem t5:testFast seeds[3]!.mass vx vy nums[3]! 5=true:=by decide +kernel
private theorem t6:testFast seeds[3]!.mass vx vy nums[3]! 6=true:=by decide +kernel
private theorem t7:testFast seeds[3]!.mass vx vy nums[3]! 7=true:=by decide +kernel
private theorem t8:testFast seeds[3]!.mass vx vy nums[3]! 8=true:=by decide +kernel
private theorem t9:testFast seeds[3]!.mass vx vy nums[3]! 9=true:=by decide +kernel
private theorem t10:testFast seeds[3]!.mass vx vy nums[3]! 10=true:=by decide +kernel
private theorem t11:testFast seeds[3]!.mass vx vy nums[3]! 11=true:=by decide +kernel
private theorem t12:testFast seeds[3]!.mass vx vy nums[3]! 12=true:=by decide +kernel
private theorem t13:testFast seeds[3]!.mass vx vy nums[3]! 13=true:=by decide +kernel
private theorem t14:testFast seeds[3]!.mass vx vy nums[3]! 14=true:=by decide +kernel
theorem solution3(k:Fin 15):certified seeds[3]! nums[3]! k=true:=by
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
