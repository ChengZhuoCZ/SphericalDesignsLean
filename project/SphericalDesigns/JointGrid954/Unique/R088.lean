import SphericalDesigns.JointGrid954.Unique.Data
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private def vx:Array Nat:=#[0x800009184e72a000800009184e72a000,0x8000000c0fee61f97ffffff3f0119e07,0x800000000fff63697ffffffff0009c97,0x80000000001537897fffffffffeac877,0x8000000000001c247fffffffffffe3dc,0x80000000000000267fffffffffffffda,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff]
private def vy:Array Nat:=#[0x800009184e72a000800009184e72a000,0x8000001ca40fbda67fffffe35bf0425a,0x800000005a315e617fffffffa5cea19f,0x80000000011c06a77ffffffffee3f959,0x8000000000037e6d7ffffffffffc8193,0x8000000000000b017ffffffffffff4ff,0x80000000000000237fffffffffffffdd,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff]
private theorem sx:steps (X seeds[88]!) vx:=by decide +kernel
private theorem sy:steps (Y seeds[88]!) vy:=by decide +kernel
private theorem t0:testFast seeds[88]!.mass vx vy nums[88]! 0=true:=by decide +kernel
private theorem t1:testFast seeds[88]!.mass vx vy nums[88]! 1=true:=by decide +kernel
private theorem t2:testFast seeds[88]!.mass vx vy nums[88]! 2=true:=by decide +kernel
private theorem t3:testFast seeds[88]!.mass vx vy nums[88]! 3=true:=by decide +kernel
private theorem t4:testFast seeds[88]!.mass vx vy nums[88]! 4=true:=by decide +kernel
private theorem t5:testFast seeds[88]!.mass vx vy nums[88]! 5=true:=by decide +kernel
private theorem t6:testFast seeds[88]!.mass vx vy nums[88]! 6=true:=by decide +kernel
private theorem t7:testFast seeds[88]!.mass vx vy nums[88]! 7=true:=by decide +kernel
private theorem t8:testFast seeds[88]!.mass vx vy nums[88]! 8=true:=by decide +kernel
private theorem t9:testFast seeds[88]!.mass vx vy nums[88]! 9=true:=by decide +kernel
private theorem t10:testFast seeds[88]!.mass vx vy nums[88]! 10=true:=by decide +kernel
private theorem t11:testFast seeds[88]!.mass vx vy nums[88]! 11=true:=by decide +kernel
private theorem t12:testFast seeds[88]!.mass vx vy nums[88]! 12=true:=by decide +kernel
private theorem t13:testFast seeds[88]!.mass vx vy nums[88]! 13=true:=by decide +kernel
private theorem t14:testFast seeds[88]!.mass vx vy nums[88]! 14=true:=by decide +kernel
theorem solution88(k:Fin 15):certified seeds[88]! nums[88]! k=true:=by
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
