import SphericalDesigns.JointGrid954.Unique.Data
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private def vx:Array Nat:=#[0x800009184e72a000800009184e72a000,0x8000000a048479887ffffff5fb7b8678,0x800000000b08b14d7ffffffff4f74eb3,0x80000000000c27447ffffffffff3d8bc,0x8000000000000d637ffffffffffff29d,0x800000000000000f7ffffffffffffff1,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff]
private def vy:Array Nat:=#[0x800009184e72a000800009184e72a000,0x80000017becf04d27fffffe84130fb2e,0x800000003dfeba017fffffffc20145ff,0x8000000000a1dbbf7fffffffff5e2441,0x800000000001a6967ffffffffffe596a,0x80000000000004507ffffffffffffbb0,0x800000000000000c7ffffffffffffff4,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff,0x80000000000000017fffffffffffffff]
private theorem sx:steps (X seeds[109]!) vx:=by decide +kernel
private theorem sy:steps (Y seeds[109]!) vy:=by decide +kernel
private theorem t0:testFast seeds[109]!.mass vx vy nums[109]! 0=true:=by decide +kernel
private theorem t1:testFast seeds[109]!.mass vx vy nums[109]! 1=true:=by decide +kernel
private theorem t2:testFast seeds[109]!.mass vx vy nums[109]! 2=true:=by decide +kernel
private theorem t3:testFast seeds[109]!.mass vx vy nums[109]! 3=true:=by decide +kernel
private theorem t4:testFast seeds[109]!.mass vx vy nums[109]! 4=true:=by decide +kernel
private theorem t5:testFast seeds[109]!.mass vx vy nums[109]! 5=true:=by decide +kernel
private theorem t6:testFast seeds[109]!.mass vx vy nums[109]! 6=true:=by decide +kernel
private theorem t7:testFast seeds[109]!.mass vx vy nums[109]! 7=true:=by decide +kernel
private theorem t8:testFast seeds[109]!.mass vx vy nums[109]! 8=true:=by decide +kernel
private theorem t9:testFast seeds[109]!.mass vx vy nums[109]! 9=true:=by decide +kernel
private theorem t10:testFast seeds[109]!.mass vx vy nums[109]! 10=true:=by decide +kernel
private theorem t11:testFast seeds[109]!.mass vx vy nums[109]! 11=true:=by decide +kernel
private theorem t12:testFast seeds[109]!.mass vx vy nums[109]! 12=true:=by decide +kernel
private theorem t13:testFast seeds[109]!.mass vx vy nums[109]! 13=true:=by decide +kernel
private theorem t14:testFast seeds[109]!.mass vx vy nums[109]! 14=true:=by decide +kernel
theorem solution109(k:Fin 15):certified seeds[109]! nums[109]! k=true:=by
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
