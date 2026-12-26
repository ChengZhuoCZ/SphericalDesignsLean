import SphericalDesigns.WindCells.Short
namespace SphericalDesigns.Mask
open SphereCert.Support
/-- Radius 129/100 on the translated chart is large enough for both independently
shifted sites. This checker uses only integer Horner evaluation per chart. -/
def tailTest(p:ZWord)(n:ℕ)(s D E:ℤ):Bool:=
 let t:=p.drop n
 let k:=(p.take n).length
 let e:=point 129 100 (absWords t)
 decide (s*129^k*100*e.2 ≤ E*D*100^k*e.1)
theorem tailTest_sound(p:ZWord)(n:ℕ){s D E:ℤ}(sp:0<s)(dp:0<D)(ok:tailTest p n s D E=true)
 {u:ℝ}(ub:|u|≤(129/100:ℝ)): |eval u p/D-eval u (p.take n)/D|≤E/s:=by
 let t:=absWords (p.drop n)
 let k:=(p.take n).length
 let e:=point 129 100 t
 have ep0:0<e.1:=by dsimp[e];rw[point_den];positivity
 have ep:0<(e.1:ℝ):=by exact_mod_cast ep0
 have dp':0<(D:ℝ):=by exact_mod_cast dp
 have sp':0<(s:ℝ):=by exact_mod_cast sp
 have nat: s*129^k*100*e.2 ≤ E*D*100^k*e.1:=of_decide_eq_true ok
 have rat: (s:ℝ)*129^k*100*(e.2:ℝ) ≤ (E:ℝ)*D*100^k*e.1:=by exact_mod_cast nat
 have hs:=trunc_error p n ub
 have ev:=point_value 129 100 t (by decide)
 change ((100:ℤ):ℝ)*(e.2:ℝ)=(e.1:ℝ)*eval (((129:ℤ):ℝ)/((100:ℤ):ℝ)) t at ev
 norm_num only[Int.cast_ofNat] at ev
 have h1: |eval u p-eval u (p.take n)|≤(129/100:ℝ)^k*(100*(e.2:ℝ)/(e.1:ℝ)):=by
  rw[show 100*(e.2:ℝ)/(e.1:ℝ)=eval (129/100) t from (div_eq_iff ep.ne').2 (ev.trans (mul_comm ..))]
  exact hs
 rw[←sub_div,abs_div,abs_of_pos dp',div_le_div_iff₀ dp' sp']
 have h2:=mul_le_mul_of_nonneg_right h1 sp'.le
 refine h2.trans ?_
 rw[div_pow]
 have cp:0<(100:ℝ)^k:=by positivity
 rw[show (129:ℝ)^k/100^k*(100*e.2/e.1)*s=(s*129^k*100*e.2)/(100^k*e.1) by ring]
 apply (div_le_iff₀ (mul_pos cp ep)).2
 linarith only[rat]
def pad (box:ZBox)(E:ℤ):ZBox:=⟨box.lo-E,box.hi+E⟩
theorem pad_ok{b:ZBox}{s E:ℤ}{x y:ℝ}(sp:0<s)(bx:b.Holds s x)(er:|y-x|≤E/s):
 (pad b E).Holds s y:=by
 have sp':0<(s:ℝ):=by exact_mod_cast sp
 have e:|y-x| * s≤E:=(le_div_iff₀ sp').mp er
 rw[←abs_of_pos sp',←abs_mul] at e
 have h:=abs_le.mp e
 rcases bx with ⟨l,r⟩
 change (↑(b.lo-E):ℝ)≤s*y ∧ s*y≤↑(b.hi+E)
 push_cast;constructor <;>linarith only[l,r,h.1,h.2]
def model (s den:ℤ)(n:ℕ)(p:ZWord):List ZBox:=(p.take n).map (put s den)
theorem true_model (p q:ZWord)(a k:ℤ){s den denQ E:ℤ}(sp:0<s)(dp:0<denQ)(kp:0<k)
 (denp:0<den)(den_eq:k*denQ=k^p.length*den)
 (n:ℕ)(tr:∀u:ℝ,(k:ℝ)*eval u q=(k:ℝ)^p.length*eval (((a:ℝ)+u)/k) p)
 (ok:tailTest q n s denQ E=true){X:ZBox}{u:ℝ}(xu:X.Holds s u)(ub:|u|≤(129/100:ℝ)):
 (pad (hornerBox s X (model s denQ n q)) E).Holds s (eval (((a:ℝ)+u)/k) p/den):=by
 have re:(k:ℝ)*denQ=(k:ℝ)^p.length*den:=by exact_mod_cast den_eq
 have kpr:0<(k:ℝ):=by exact_mod_cast kp
 have dpr:0<(den:ℝ):=by exact_mod_cast denp
 have dq:0<(denQ:ℝ):=by exact_mod_cast dp
 have same:eval (((a:ℝ)+u)/k) p/den=eval u q/denQ:=by
  apply (div_eq_div_iff dpr.ne' dq.ne').2
  apply (mul_left_cancel₀ kpr.ne')
  linear_combination (eval (((a:ℝ)+u)/k) p)*re - (den:ℝ)*tr u
 rw[same]
 exact pad_ok sp (horner_ok sp dp _ xu) (tailTest_sound q n sp dp ok ub)
#print axioms true_model
end SphericalDesigns.Mask
