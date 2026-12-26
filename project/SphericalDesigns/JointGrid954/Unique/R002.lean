import SphericalDesigns.JointGrid954.Unique.Data
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid.Unique
set_option maxRecDepth 65536
set_option maxHeartbeats 0
private def vx:Array Nat:=#[0x800009184e72a000800009184e72a000,0x7ffffee40a562f6e7ffffede4c007825,0x800000240bf8455880000022a1b311f7,0x7ffffffbc6bddf767ffffffb83cbae6b,0x800000008eddfa318000000083deb663,0x7fffffffefeacbed7fffffffee3939fb,0x8000000002363cad8000000001f6220d,0x7fffffffffc2c28f7fffffffffb98b8a,0x800000000008c4378000000000077804,0x7fffffffffff16d07ffffffffffee8c2,0x80000000000022bf8000000000001c70,0x7ffffffffffffc897ffffffffffffbad,0x800000000000008a800000000000006c,0x7ffffffffffffff37fffffffffffffee,0x80000000000000038000000000000001,0x80000000000000007fffffffffffffff]
private def vy:Array Nat:=#[0x800009184e72a000800009184e72a000,0x8000001ec6d0aca6800000127efb0632,0x800000006825527880000000259d5591,0x8000000001606bed80000000004c7ec7,0x800000000004a8928000000000009b90,0x8000000000000fc4800000000000013c,0x80000000000000368000000000000002,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000,0x80000000000000018000000000000000]
private theorem sx:steps (X seeds[2]!) vx:=by decide +kernel
private theorem sy:steps (Y seeds[2]!) vy:=by decide +kernel
private theorem t0:testFast seeds[2]!.mass vx vy nums[2]! 0=true:=by decide +kernel
private theorem t1:testFast seeds[2]!.mass vx vy nums[2]! 1=true:=by decide +kernel
private theorem t2:testFast seeds[2]!.mass vx vy nums[2]! 2=true:=by decide +kernel
private theorem t3:testFast seeds[2]!.mass vx vy nums[2]! 3=true:=by decide +kernel
private theorem t4:testFast seeds[2]!.mass vx vy nums[2]! 4=true:=by decide +kernel
private theorem t5:testFast seeds[2]!.mass vx vy nums[2]! 5=true:=by decide +kernel
private theorem t6:testFast seeds[2]!.mass vx vy nums[2]! 6=true:=by decide +kernel
private theorem t7:testFast seeds[2]!.mass vx vy nums[2]! 7=true:=by decide +kernel
private theorem t8:testFast seeds[2]!.mass vx vy nums[2]! 8=true:=by decide +kernel
private theorem t9:testFast seeds[2]!.mass vx vy nums[2]! 9=true:=by decide +kernel
private theorem t10:testFast seeds[2]!.mass vx vy nums[2]! 10=true:=by decide +kernel
private theorem t11:testFast seeds[2]!.mass vx vy nums[2]! 11=true:=by decide +kernel
private theorem t12:testFast seeds[2]!.mass vx vy nums[2]! 12=true:=by decide +kernel
private theorem t13:testFast seeds[2]!.mass vx vy nums[2]! 13=true:=by decide +kernel
private theorem t14:testFast seeds[2]!.mass vx vy nums[2]! 14=true:=by decide +kernel
theorem solution2(k:Fin 15):certified seeds[2]! nums[2]! k=true:=by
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
