import SphericalDesigns.SourceSolve954.ExteriorObservation
import SphericalDesigns.SourceSolve954.GaugeTransfer
import SphericalDesigns.SourceSolve954.PoleReflection
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Finset Full EndpointMatrix
noncomputable section
set_option maxRecDepth 65536
set_option maxHeartbeats 650000
def outerBin(p:Fin 505):Fin 1009:=⟨1008-p.val,by omega⟩
theorem split_true_bins {V:Type*}[AddCommMonoid V](f:ZMod 1009→V):
 (∑z:ZMod 1009,f z)=(∑j:Fin 504,f (j.val:ZMod 1009))+(∑p:Fin 505,f (outerBin p)):=by
 change (∑z:Fin (504+505),f z)=_
 rw[Fin.sum_univ_add]
 congr 1
 rw[←Equiv.sum_comp (Fin.revPerm (n:=505)) (fun q:Fin 505=>f (q.natAdd 504))]
 apply sum_congr rfl;intro p _
 apply congrArg f;apply Fin.ext;change 504+(505-(p.val+1))=1008-p.val;omega
lemma fold_congr(c:Bool)(p:Fin 505):
 (negbin (gaugeIx c p):ZMod 1009)=(outerBin p:ZMod 1009):=by
 have h:=negbin_congr (gaugeIx c p)
 have e:site (gaugeIx c p)=p.val:=(given_inverse ..).2
 have k:(negbin (gaugeIx c p):ZMod 1009)=(-(p.val:ℤ)-1:ℤ):=by
   rw[←e];exact (ZMod.intCast_eq_intCast_iff_dvd_sub ((-((site (gaugeIx c p)):ℤ))-1) _ 1009).mpr h |>.symm
 rw[k]
 have a:((1008-p.val:ℕ):ℤ)=1009+(-(p.val:ℤ)-1):=by rw[Int.ofNat_sub (by omega)];omega
 have q:=congrArg (fun x:ℤ=>(x:ZMod 1009)) a
 simp only[Int.cast_natCast,Int.cast_add,Int.cast_ofNat,show (1009:ZMod 1009)=0 by decide,zero_add] at q
 exact q.symm.trans (ZMod.natCast_zmod_val (n:=1009) (outerBin p))
lemma grid_body(c:Bool)(v:Node→ℝ)(k:ℤ):
 body c k v=body c ((k:ZMod 1009).val:ℤ) v:=by
 unfold body action; simp_rw[sampling_congr];rw[Int.cast_natCast,ZMod.natCast_zmod_val]
/-- The true exterior solution really supplies the two omitted coordinates
at 1008−p. It is not enough to restrict the inverse's output to 504 rows. -/
theorem complete_exterior(src:Bool→ZMod 1009→ℂ)(v:Node→ℝ)
 (sol:∀i,trueOperator 4 v i=sgn i*(src (sector i) (negbin i:ZMod 1009)).re)
 (c:Bool)(p:Fin 505):
 gaugeVal c v p=(src c (outerBin p)).re+(body c (outerBin p).val v).re:=by
 let i:=gaugeIx c p
 have sec:sector i=c:=(given_inverse ..).1
 have Z:(negbin i:ZMod 1009)=(outerBin p:ZMod 1009):=fold_congr c p
 have a:=sol i
 rw[trueOperator,op_sub,op_one] at a
 change v i-op (physicalA 4) v i=_ at a
 rw[←body_at_exterior,sec,Z,grid_body c v (negbin i),Z] at a
 change v i - sgn i * (body c ((outerBin p).val:ℤ) v).re = sgn i * (src c (outerBin p)).re at a
 change sgn i*v i=_
 calc
  _=sgn i*((sgn i)*(src c (outerBin p)).re+sgn i*(body c (outerBin p).val v).re):=by congr 1;linarith only[a]
  _= _:=by
   rw[show ∀x y z:ℝ,x*(x*y+x*z)=(x*x)*(y+z) by intros;ring,ss,one_mul]
#print axioms complete_exterior
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
