import SphericalDesigns.JointGrid954.Unique.Data
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private def vx:Array Nat:=#[0x800009184e72a000800009184e72a000,0x8000001ea9bfdde87fffffe156402218,0x800000006760f9157fffffff989f06eb,0x80000000015c891e7ffffffffea376e2,0x80000000000497127ffffffffffb68ee,0x8000000000000f7a7ffffffffffff086,0x80000000000000357fffffffffffffcb,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff]
private def vy:Array Nat:=#[0x800009184e72a000800009184e72a000,0x8000005f3dda11637fffffa0c225ee9d,0x80000003e55cf05a7ffffffc1aa30fa6,0x8000000028cc4fc57fffffffd733b03b,0x8000000001ab3c0e7ffffffffe54c3f2,0x80000000001179f97fffffffffee8607,0x800000000000b7047fffffffffff48fc,0x800000000000077d7ffffffffffff883,0x800000000000004f7fffffffffffffb1,0x80000000000000047ffffffffffffffc,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff]
private theorem sx:steps (X seeds[33]!) vx:=by decide +kernel
private theorem sy:steps (Y seeds[33]!) vy:=by decide +kernel
private theorem t0:testFast seeds[33]!.mass vx vy nums[33]! 0=true:=by decide +kernel
private theorem t1:testFast seeds[33]!.mass vx vy nums[33]! 1=true:=by decide +kernel
private theorem t2:testFast seeds[33]!.mass vx vy nums[33]! 2=true:=by decide +kernel
private theorem t3:testFast seeds[33]!.mass vx vy nums[33]! 3=true:=by decide +kernel
private theorem t4:testFast seeds[33]!.mass vx vy nums[33]! 4=true:=by decide +kernel
private theorem t5:testFast seeds[33]!.mass vx vy nums[33]! 5=true:=by decide +kernel
private theorem t6:testFast seeds[33]!.mass vx vy nums[33]! 6=true:=by decide +kernel
private theorem t7:testFast seeds[33]!.mass vx vy nums[33]! 7=true:=by decide +kernel
private theorem t8:testFast seeds[33]!.mass vx vy nums[33]! 8=true:=by decide +kernel
private theorem t9:testFast seeds[33]!.mass vx vy nums[33]! 9=true:=by decide +kernel
private theorem t10:testFast seeds[33]!.mass vx vy nums[33]! 10=true:=by decide +kernel
private theorem t11:testFast seeds[33]!.mass vx vy nums[33]! 11=true:=by decide +kernel
private theorem t12:testFast seeds[33]!.mass vx vy nums[33]! 12=true:=by decide +kernel
private theorem t13:testFast seeds[33]!.mass vx vy nums[33]! 13=true:=by decide +kernel
private theorem t14:testFast seeds[33]!.mass vx vy nums[33]! 14=true:=by decide +kernel
theorem solution33(k:Fin 15):certified seeds[33]! nums[33]! k=true:=by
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
