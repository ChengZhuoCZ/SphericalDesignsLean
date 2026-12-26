import SphericalDesigns.Mass954.All
import SphericalDesigns.Polar954Seed
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
open Real BoxFFT SphereCert.Support Kernel.Characteristic Wide PolarGrid
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 32768
def prefLine(j:ℕ):ℝ:=1-(cumulative j+cumulative (j+1))/910116
def approxLine(j:ℕ):ℝ:=1-((nom j:ℝ)+(nom (j+1):ℝ))/(10^9*910116)
lemma c2pos :0<cos (2*α):=by rw[cos_two_mul];nlinarith only[c09]
lemma true_line(j:ℕ):cos ((4*(j:ℝ)+3)*α)*cos (2*α) = cos α*prefLine j :=by
 have h:=Real.cos_add_cos ((4*(j:ℝ)+1)*α) ((4*(j:ℝ)+5)*α)
 rw[show (((4*(j:ℝ)+1)*α)+((4*(j:ℝ)+5)*α))/2=(4*(j:ℝ)+3)*α by ring,
     show (((4*(j:ℝ)+1)*α)-((4*(j:ℝ)+5)*α))/2= -(2*α) by ring,cos_neg] at h
 unfold prefLine;rw[telescoping,telescoping,Nat.cast_add,Nat.cast_one,show 4*((j:ℝ)+1)+1=4*j+5 by ring]
 field_simp [cospos.ne'];ring_nf at h ⊢;linarith only[h]
lemma line_close(j:Fin 504):|prefLine j.val-approxLine j.val|≤3/10^15:=by
 have h:=abs_lt.mp (actual_prefix j.val (by omega))
 have g:=abs_lt.mp (actual_prefix (j.val+1) (by omega))
 unfold prefLine approxLine;norm_num only[D,Int.cast_pow,Int.cast_ofNat] at h g;rw[abs_le];constructor <;> linarith only[h.1,h.2,g.1,g.2]
lemma line_cap(j:ℕ):|prefLine j|≤2:=by
 have eq:prefLine j=cos ((4*(j:ℝ)+3)*α)*cos (2*α)/cos α:=by rw[true_line];field_simp[cospos.ne']
 have m:=mul_le_mul (abs_cos_le_one ((4*(j:ℝ)+3)*α)) (abs_cos_le_one (2*α)) (abs_nonneg _) (by norm_num)
 rw[eq,abs_div,abs_mul,abs_of_pos cospos,div_le_iff₀ cospos];linarith only[c09,m]
def secGain:ℝ:=xStar 954 (winH 954 1009) (1/954)*cos α/cos (2*α)
def gainNum:ℤ:=1463266740786165
def denBox:ZBox:=msub (intMulB (numul C954.p.re C954.p.re) 2) (realRQ 1)
def gainBox:ZBox:=numul (numul C954.xs C954.p.re) (reciprocal Q300 denBox)
lemma gain_precision:|secGain-(gainNum:ℝ)/10^15|≤1/10^15:=by
 have c:=C954.p_true.1
 rw[thetaPhase_re,show π*((1/(2*1009):ℚ):ℝ)=α by norm_num[α];ring] at c
 have hp:=subH (intMulB_sound 2 (mulH c c)) (ratCell_sound Q300 1)
 have v:denBox.Holds Q300 (cos (2*α)):=by convert hp using 1;rw[cos_two_mul];push_cast;ring
 have w:=mulH (mulH C954.xs_true c) (reciprocal_ok (by decide) (of_decide_eq_true (show strict denBox from by decide +kernel)) v)
 have f: (Q300:ℤ)*(gainNum-1)≤10^15*gainBox.lo ∧ 10^15*gainBox.hi≤(Q300:ℤ)*(gainNum+1):=by decide +kernel
 have v':gainBox.Holds Q300 secGain:=by simpa only[secGain, div_eq_mul_inv] using w
 have l:(Q300:ℝ)*((gainNum:ℝ)-1)≤10^15*(gainBox.lo:ℝ):=by exact_mod_cast f.1
 have u:10^15*(gainBox.hi:ℝ)≤(Q300:ℝ)*((gainNum:ℝ)+1):=by exact_mod_cast f.2
 have z: (0:ℝ)<Q300:=by norm_num[Q300]
 have lx:=mul_le_mul_of_nonneg_left v'.1 (show 0≤(10:ℝ)^15 by norm_num)
 have ux:=mul_le_mul_of_nonneg_left v'.2 (show 0≤(10:ℝ)^15 by norm_num)
 simp only [Int.cast_natCast] at lx ux
 have lb : (gainNum:ℝ)-1≤10^15*secGain:=by
  apply (mul_le_mul_iff_of_pos_left z).mp
  exact l.trans (by convert lx using 1 <;>ring)
 have ub : 10^15*secGain≤(gainNum:ℝ)+1:=by
  apply (mul_le_mul_iff_of_pos_left z).mp
  exact (by convert ux using 1 <;>ring : (Q300:ℝ)*(10^15*secGain)≤10^15*(gainBox.hi:ℝ)).trans u
 rw[abs_le];constructor <;>linarith only[lb,ub]
def secularNum(j:ℕ):ℝ:=(gainNum:ℝ)/10^15*approxLine j
theorem secular_all(j:Fin 504):
 |xStar 954 (winH 954 1009) (1/954)*cos ((4*(j.val:ℝ)+3)*α)-secularNum j|<7/10^15:=by
 have e:=true_line j.val
 have ident:xStar 954 (winH 954 1009) (1/954)*cos ((4*(j.val:ℝ)+3)*α)=secGain*prefLine j :=by
  have eq:cos ((4*(j.val:ℝ)+3)*α)=(cos α*prefLine j)/cos (2*α):=(eq_div_iff c2pos.ne').2 e
  rw[eq];unfold secGain;ring
 rw[ident,secularNum,show secGain*prefLine j.val-(gainNum:ℝ)/10^15*approxLine j.val=
   (secGain-(gainNum:ℝ)/10^15)*prefLine j.val + (gainNum:ℝ)/10^15*(prefLine j.val-approxLine j.val) by ring]
 apply lt_of_le_of_lt (abs_add_le ..);rw[abs_mul,abs_mul]
 have q:=mul_le_mul gain_precision (line_cap j) (abs_nonneg _) (by norm_num)
 have p:=mul_le_mul_of_nonneg_left (line_close j) (abs_nonneg ((gainNum:ℝ)/10^15))
 norm_num[gainNum] at p q ⊢;linarith only[q,p]
#print axioms secular_all
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954
