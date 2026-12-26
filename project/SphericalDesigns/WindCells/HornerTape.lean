import SphericalDesigns.WindCells.Short
namespace SphericalDesigns.Mask
open SphereCert.Support
/-- Consecutive dyadic pairs are proposed by the generator; every gate is
validated as an exact *outward interval computation* by the Lean kernel. -/
def tape (s:ℤ)(X:ZBox):List ZBox→List ZBox→Bool
 | [],ys=>decide (ys=[⟨0,0⟩])
 | k::p,v::w::q=>decide (v=plusB k (mulOut s X w)) && tape s X p (w::q)
 | _::_,_=>false
theorem tape_sound (s:ℤ)(X:ZBox)(p vs:List ZBox)(h:tape s X p vs=true):
 ∃w,vs=hornerBox s X p::w:=by
 induction p generalizing vs with
 | nil=>
  have b:vs=[⟨0,0⟩]:=of_decide_eq_true h
  exact ⟨[],b⟩
 | cons k p ih=>
  rcases vs with _|⟨v,vs⟩
  · cases h
  rcases vs with _|⟨w,q⟩
  · cases h
  simp only[tape,Bool.and_eq_true,decide_eq_true_eq] at h
  obtain ⟨r,eq⟩:=ih _ h.2
  obtain ⟨ww,_⟩:=List.cons.inj eq
  exact ⟨w::q,by simp only[h.1,ww,hornerBox]⟩
theorem first_of_tape {s:ℤ}{X z:ZBox}{p r:List ZBox}(check:tape s X p (z::r)=true):hornerBox s X p=z:=by
 obtain ⟨t,eq⟩:=tape_sound _ _ _ _ check
 exact (List.cons.inj eq).1.symm
#print axioms first_of_tape
end SphericalDesigns.Mask
