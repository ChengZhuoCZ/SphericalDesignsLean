import SphericalDesigns.LatitudeDirectMassCheck
import SphericalDesigns.LatitudeNonlinearGrid
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
open Real Complex Finset SphereCert.Support BoxFFT
open scoped ComplexConjugate
noncomputable section
set_option maxHeartbeats 1200000
set_option maxRecDepth 32768
def doubled(u:Box):Box:=addB u u
def part(s:Bool)(E x y:Box):Box:=
 doubled (addB (mulB Q300 (branch s E false) x) (mulB Q300 (branch s (conjugate E) true) y))
lemma part_true {s:Bool}{E x y:Box}{e X Y:ℂ}
 (a:Holds Q300 E e)(b:Holds Q300 x X)(c:Holds Q300 y Y):
 Holds Q300 (part s E x y) ((quarter s).1*e*X+(quarter s).2*(conj e)*Y):=by
 have qp:0<(Q300:ℤ):=by decide
 have g:=hadd (hmul qp (branch_ok (s:=s) (j:=false) a) b) (hmul qp (branch_ok (s:=s) (j:=true) (hcj a)) c)
 convert hadd g g using 1;dsimp;ring
def nonlinTerm(s:Bool)(i:Fin 50)(n:ℕ)(x y:Box):Box:=
 let E:=half i
 let mix:=Numeric.minus (part s (conjugate E) x y) (part s E (conjugate x) (conjugate y))
 let w:=Numeric.scale Q300 (mulOut Q300 (invPosB Q300 (sinHalf i)) (ratCell Q300 ((qratio i)^n*(n.factorial:ℚ)))) mix
 if s then w else Numeric.divided (Numeric.rot w) 2
lemma half_neg (i:Fin 50): conj (W (Operator.realRatio i/2) 1)=W (-(Operator.realRatio i/2)) 1:=by
 rw[phase_flip];unfold W;push_cast;ring_nf
lemma neg_minus (i:Fin 50): W (-(Operator.realRatio i/2)) (-1)=W (Operator.realRatio i/2) 1:=by
 unfold W;push_cast;ring_nf
lemma nonlin_sound(s:Bool)(i:Fin 50)(n:ℕ)(k:ℤ){x y:Box}
 (hx:Holds Q300 x (conv (intervalCoeff (ν k (Operator.realRatio i/2))) (betaSeries (ν k (Operator.realRatio i/2))) n))
 (hy:Holds Q300 y (conv (intervalCoeff (ν k (-(Operator.realRatio i/2)))) (betaSeries (ν k (-(Operator.realRatio i/2)))) n)):
 Holds Q300 (nonlinTerm s i n x y) (Operator.physCoeff (termF s n i) k):=by
 let a:=Operator.realRatio i
 have qp:0<(Q300:ℤ):=by decide
 have pos:0<(sinHalf i).lo:=lt_of_lt_of_le (by decide:0<(Q300:ℤ)/2) (le_max_right ..)
 have d:=invPosB_sound qp pos (sinHalf_ok i)
 have scl:=mulOut_sound qp d (ratCell_sound Q300 ((qratio i)^n*(n.factorial:ℚ)))
 have p:=part_true (s:=s) (hcj (half_ok i)) hx hy
 have m:=part_true (s:=s) (half_ok i) (hcj hx) (hcj hy)
 simp only[map_star,starRingEnd_self_apply,star_star] at p
 have w:=Numeric.hscale (by decide:0<Q300) scl (Numeric.hminus p m)
 rw[←only_interval,←only_interval] at w
 simp only[map_div₀,map_natCast,Rat.cast_mul,Rat.cast_pow,qratio_real,Rat.cast_natCast] at w
 change Holds Q300 _ (Operator.physCoeff (fun t=>component s (pairAt a t (source n))) k)
 rw[source_fourier];unfold trigPhysical hm
 rw[reflected_jets,reflected_jets]
 simp only[sub_zero,zero_sub]
 have en:=phase_flip (a/2) 1
 simp only[←en,show W (-(a/2)) (-1)=W (a/2) 1 from neg_minus i,←half_neg i]
 have nf:(n.factorial:ℂ)≠0:=by exact_mod_cast Nat.factorial_ne_zero n
 dsimp[a] at *
 cases s
 · convert Numeric.hdiv (d:=2) (by decide) (Numeric.hrot w) using 1
   simp only[basePref,Bool.false_eq_true,ite_false,ite_true,Complex.ofReal_mul,Complex.ofReal_pow,Complex.ofReal_div,Complex.ofReal_inv,Complex.ofReal_one,Complex.ofReal_natCast]
   simp only[←half_neg i]
   field_simp <;> ring
 · convert w using 1
   simp only[basePref,ite_true,Complex.ofReal_mul,Complex.ofReal_pow,Complex.ofReal_div,Complex.ofReal_inv,Complex.ofReal_one,Complex.ofReal_natCast]
   simp only[←half_neg i]
   field_simp <;> ring
#print axioms nonlin_sound
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide
