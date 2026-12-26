import SphericalDesigns.Box954.SlicedLongitude
import SphericalDesigns.Box954.DiagonalColumn
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset FiniteBand Staggered SphericalDesigns.Polar
noncomputable section
set_option maxRecDepth 32768
set_option maxHeartbeats 800000
theorem central_labels{N:ℕ}[NeZero N](lo:1227≤N)(hi:N≤1500):
 let r:=N-953;let z:ZMod N:=953
 z≠0 ∧ z≠-z ∧ representativeMag z=r ∧
 Sum.inl topOrder∉signedBin N r ∧ Sum.inr topOrder∈signedBin N r ∧ aliasIx N r (.inr topOrder)= -1:=by
 let z:ZMod N:=953
 let r:=N-953
 have e:r+953=N:=by dsimp[r];omega
 have rv:r<N:=by dsimp[r];omega
 have va:z.val=953:=ZMod.val_natCast_of_lt (a:=953) (by omega)
 have nz:z≠0:=by intro h;rw[h,ZMod.val_zero] at va;omega
 have opp:(r:ZMod N)= -z:=by
  apply eq_neg_iff_add_eq_zero.mpr
  change (r:ZMod N)+(953:ℕ)=0
  rw[←Nat.cast_add,e,ZMod.natCast_self]
 have diff:z≠-z:=by
  intro h
  have p:=congrArg ZMod.val (h.trans opp.symm)
  rw[va,ZMod.val_natCast_of_lt rv] at p;dsimp[r] at p;omega
 letI:NeZero z:=⟨nz⟩
 have mag:representativeMag z=r:=by rw[representativeMag,←opp,ZMod.val_natCast_of_lt rv,va,min_eq_right (by dsimp[r];omega)]
 have pc:(positions (.inl topOrder):ZMod N)=z:=by change ((953:ℤ):ZMod N)=953;norm_num
 have nc:(positions (.inr topOrder):ZMod N)= -z:=by change ((-(953:ℤ):ℤ):ZMod N)= -z;push_cast;rfl
 have absP:Sum.inl topOrder∉signedBin N r:=by
  intro h;have g:((positions (.inl topOrder):ℤ):ZMod N)=(r:ZMod N):=by simpa only[Int.cast_natCast] using (mem_filter.mp h).2
  rw[pc,opp] at g;exact diff g
 have absN:Sum.inr topOrder∈signedBin N r:=by
  apply mem_filter.mpr; refine ⟨mem_univ _,?_⟩;rw[Int.cast_natCast,nc,opp]
 refine ⟨nz,diff,mag,absP,absN,?_⟩
 have h:=alias_identity absN
 have neg:positions (Sum.inr topOrder)= -(953:ℤ):=rfl
 have rr:(r:ℤ)+953=N:=by exact_mod_cast e
 have v:aliasIx N r (.inr topOrder)*(N:ℤ)=(-1:ℤ)*N:=by linarith only [h,neg,rr]
 exact mul_right_cancel₀ (by positivity:(N:ℤ)≠0) v
def positiveRate (north:Bool):ℝ:=if north then 16/100 else 82/1000
def lossRate (north:Bool):ℝ:=if north then 194/1000 else 91/1000
theorem central_prices{d N:ℕ}[NeZero N](lo:1227≤N)(hi:N≤1500)(hd:45≤d)(north:Bool):
 let r:=N-953;let P:=rulePlan d N r north;
 -lossRate north≤realWeights N r P true (.inr topOrder) ∧
 positiveRate north≤realWeights N r P false (.inr topOrder):=by
 let r:=N-953
 have nz:r≠0:=by dsimp[r];omega
 have ch:¬(d=0∨100*r≤(if d=1 then 19 else 22)*N):=by simp only[if_neg (by omega:d≠1)];dsimp[r];omega
 have m:d≠40:=by omega
 have s:¬(41≤r∧r≤66∧17≤d∧d≤27):=by omega
 have b:¬r≤66:=by dsimp[r];omega
 have v:¬d≤44:=by omega
 have ky:= (central_labels lo hi).2.2.2.2.2
 change aliasIx N (r:ℤ) (Sum.inr topOrder)= -1 at ky
 change -lossRate north≤realWeights N r (rulePlan d N r north) true (.inr topOrder) ∧ positiveRate north≤realWeights N r (rulePlan d N r north) false (.inr topOrder)
 cases north <;> by_cases one:(signedBin N (r:ℤ)).card=1 <;>
   simp only [realWeights,one,if_true,if_false,rulePlan,nz,ch,m,s,b,v,Bool.false_eq_true,
     planned,ky,largest,positiveRate,lossRate] <;>norm_num
#print axioms central_labels
#print axioms central_prices
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
