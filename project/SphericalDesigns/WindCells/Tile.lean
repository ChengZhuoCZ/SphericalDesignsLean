import SphericalDesigns.WindCells.Guard
import SphericalDesigns.WindCells.Positions
namespace SphericalDesigns.Mask.Sample
open SphereCert.Support SphericalDesigns.GramCertificate
open Coefficients.Chart
noncomputable def fields (y:ℝ)(g:Nat):ℝ:=eval y (field g)/Coefficients.den
def Verified(a l r:ℤ)(c:Bool)(bs:Nat→List ZBox)(V:Nat→ZBox):Prop:=
 (∀g<7,checked a g (bs g)=true)∧
 (-129*s≤100*(frac a l r).lo ∧ 100*(frac a l r).hi≤129*s) ∧
 (∀g<7,pad (hornerBox s (frac a l r) (bs g)) allowance=V g) ∧ guard c (interval l r net) V=true
def bounded (l r:ℤ)(c:Bool):Prop:=∀ {x y z a b p q:ℝ}, 0≤x→(l:ℝ)/net≤x→x≤(r:ℝ)/net→
 |y-x|≤61/100*x^2/310→|z-x|≤61/100*x^2/310→
 9976/10000≤a→a≤10024/10000→9976/10000≤b→b≤10024/10000→
 |p|≤1→|q|≤1→∀v:Fin 4→ℝ,
 form (Mreal x a b p q (fields y) (fields z)) v≤form (fun i j=>if i=j then boundR c i else 0) v
theorem tile{a l r:ℤ}{c:Bool}{bs:Nat→List ZBox}{F:Nat→ZBox}(h:Verified a l r c bs F):bounded l r c:=by
 obtain ⟨ok,⟨bl,br⟩,bands,gd⟩:=h
 intro x y z alpha beta p q xp lx xr dy dz al ar cl cr pm qm v
 have f {u:ℝ}(d:|u-x|≤61/100*x^2/310)(g:Nat)(g7:g<7):(F g).Holds s (fields u g):=by
  rw[←bands g g7];exact physical_cell a l r bs ok bl br xp lx xr d g g7
 exact certified_comparison c _ F gd (f dy) (f dz) (interval_ok (by decide : 0<net) lx xr)
  (ratioOk al ar) (ratioOk cl cr) pm qm v
theorem join{l k r:ℤ}{c:Bool}(L:bounded l k c)(R:bounded k r c):bounded l r c:=by
 intro x y z a b p q xp low high
 by_cases h:x≤(k:ℝ)/net
 · exact L xp low h
 · exact R xp (le_of_not_ge h) high
#print axioms tile
end SphericalDesigns.Mask.Sample
