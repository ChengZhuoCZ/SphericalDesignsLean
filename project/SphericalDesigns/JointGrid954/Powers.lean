import SphericalDesigns.JointGrid954.Input
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid
set_option maxRecDepth 65536
set_option maxHeartbeats 1500000
def X(r:Row):BoxI:=cell (rawI r.xl r.xu) r.mass
def Y(r:Row):BoxI:=if r.dist=0 then cell (plusI (powI (X r) 2) (coeff (-1) 4)) 2 else cell (rawI r.yl r.yu) r.mass
def pget(v:Array Nat)(k:Nat):BoxI:=
 let a:=v[k]!
 (Int.ofNat (a%2^64)-2^63,Int.ofNat (a/2^64)-2^63)
def steps(x:BoxI)(v:Array Nat):Prop:=
 pget v 0=(q,q) ∧ ∀k:Fin 15,pget v (k.val+1)=prodI (pget v k.val) x
instance(x:BoxI)(v:Array Nat):Decidable (steps x v):=by unfold steps;infer_instance
theorem steps_sound(x:BoxI)(v:Array Nat)(h:steps x v)(k:Nat)(hk:k≤15):powI x k=pget v k:=by
 induction k with
 |zero=>exact h.1.symm
 |succ k ih=> rw[powI,ih (by omega)];exact (h.2 ⟨k,by omega⟩).symm
def monoFast(v w:Array Nat)(t:TmI):BoxI:=
 prodI (prodI (coeff t.1 t.2.1) (pget v t.2.2.1)) (pget w t.2.2.2)
def fastCell(m:Nat)(v w:Array Nat)(k:Nat):BoxI:=
 let a:=(ts k).foldr (fun p u=>plusI (monoFast v w p) u) (0,0)
 (m*a.1,m*a.2)
def safe(t:TmI):Bool:=decide (t.2.2.1≤15 ∧ t.2.2.2≤15)
theorem allDegrees: ∀i:Fin 15,(ts (i.val+1)).all safe=true:=by decide +kernel
theorem cell_fast_eq(r:Row)(v w:Array Nat)(px:steps (X r) v)(py:steps (Y r) w)(k:Fin 15):
 fromRow r (k.val+1)=fastCell r.mass v w (k.val+1):=by
 have eq(z:List TmI)(h:z.all safe=true):
  z.foldr (fun p u=>plusI (monoI (X r) (Y r) p) u) (0,0)=z.foldr (fun p u=>plusI (monoFast v w p) u) (0,0):=by
  induction z with
  |nil=>rfl
  |cons a t ih=>
    have e:safe a=true ∧ t.all safe=true:=by simpa only[List.all_cons,Bool.and_eq_true] using h
    have bounds:a.2.2.1≤15 ∧ a.2.2.2≤15:=of_decide_eq_true e.1
    have mon:monoI (X r) (Y r) a=monoFast v w a:=by
     unfold monoI monoFast;rw[steps_sound _ _ px _ bounds.1,steps_sound _ _ py _ bounds.2]
    simpa only[List.foldr_cons,mon,ih e.2]
 exact congrArg (fun t:BoxI=>(r.mass*t.1,r.mass*t.2)) (eq _ (allDegrees k))
def testFast(m:Nat)(v w:Array Nat)(u:Three)(k:Fin 15):Bool:=
 let p:=fastCell m v w (k.val+1)
 decide (unword u.1 k.val*q≤p.1*e ∧ p.2*e≤unword u.2.1 k.val*q)
theorem by_fast(r:Row)(v w:Array Nat)(u:Three)(h:steps (X r) v)(g:steps (Y r) w)(k:Fin 15)(ok:testFast r.mass v w u k=true):
 certified r u k=true:=by unfold certified;rw[cell_fast_eq r v w h g k];exact ok
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Grid
