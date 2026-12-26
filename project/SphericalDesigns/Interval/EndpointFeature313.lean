import SphericalDesigns.Interval.ConcreteSeed313
import SphericalDesigns.Interval.WaveRecurrences
namespace SphereCert.Support.Seed313.Endpoint
set_option maxRecDepth 60000
set_option maxHeartbeats 0
def a₁:ℕ:=7152330881747652
def a₂:ℕ:=7166989207958944
noncomputable def θ (a:ℕ):ℝ := (a:ℝ)/D
def aBox (a:ℕ):ZBox:=⟨(a:ℤ)*2^108,(a:ℤ)*2^108⟩
def computedSin (a:ℕ): ZBox:=padOne (polyBox B (aBox a) (fun k => (trigSigns k).1) 61)
def si₁:ZBox:=⟨1461281919887972937735853284622339119109403312128,1461281919887972937735853284622339963534333444096⟩
def si₂:ZBox:=⟨1461191698577527506790145052208458857685006155776,1461191698577527506790145052208459702109936287744⟩

theorem sinInside {a:ℕ} {z:ZBox} (hap:0<a) (hdag:50*a<157*D)
    (hlo:z.lo≤(computedSin a).lo) (hhi:(computedSin a).hi≤z.hi) :
    z.Holds B (Real.sin (θ a)) := by
  have hb:0<B:=by decide
  have hd:0<D:=by decide
  have eq : (B:ℝ)*θ a=(a:ℝ)*2^108 := by norm_num[θ,B,D];ring
  have hθ:(aBox a).Holds (B:ℤ) (θ a) := by
    simp only [ZBox.Holds,aBox,Int.cast_natCast,Int.cast_mul,Int.cast_pow,Int.cast_ofNat,eq,le_refl,and_self]
  have cur:=dyadic_angles hap hd hdag
  have cut:4^(61+1)*B≤(61+1).factorial:=by decide
  have h:(computedSin a).Holds B (Real.sin (θ a)):=(verifiedTrig hb hθ cur.1 cur.2.1.le cut).1
  exact ⟨(show (z.lo:ℝ)≤(computedSin a).lo by exact_mod_cast hlo).trans h.1,
    h.2.trans (show ((computedSin a).hi:ℝ)≤z.hi by exact_mod_cast hhi)⟩

def stepQ (j:ℕ):ℚ := (((2*(j+1)+1:ℕ):ℚ)/((2*(j+1):ℕ):ℚ))
def diagQ : ℕ→ℚ
  | 0=>1
  | j+1=>diagQ j*stepQ j
noncomputable def diagP : ℕ→ℝ
  | 0=>1
  | j+1=>diagP j*Real.sqrt (stepQ j:ℝ)

theorem diag_square (m:ℕ) : (diagP m)^2=(diagQ m:ℝ) := by
  induction m with
  | zero=>simp [diagP,diagQ]
  | succ j ih=>
    have h:0≤(stepQ j:ℝ) := by unfold stepQ;push_cast;positivity
    simp only [diagP,diagQ,mul_pow,ih,Real.sq_sqrt h,Rat.cast_mul]

theorem diag_positive (m:ℕ) : 0≤diagP m := by
  induction m with
  | zero=>norm_num[diagP]
  | succ j ih=>exact mul_nonneg ih (Real.sqrt_nonneg _)

def p:ℕ:=491090804800620442567986373581044963372948689957702422090026147388375066811187470026310616365734908132339887403119358559455679691347925311501818848624358056066561128217719444057
def q:ℕ:=79525627968056139463677738598573278895135993464607250158608178803885802171853830442474854331627843713775276879635525378617680507670855557048124920526842321639234075089604125392896
def f:ℕ:=114848850791701792183231976025398425711552396173
def fb:ZBox:=⟨f,f+1⟩
noncomputable def coeff:ℝ := Real.sqrt (3159/9859600:ℝ)*(293/Real.sqrt (293*294:ℝ))*diagP 293
def diagN : ℕ → ℕ
  | 0=>1
  | j+1=>diagN j * (2*(j+1)+1)
def diagD : ℕ → ℕ
  | 0=>1
  | j+1=>diagD j * (2*(j+1))
theorem denPos (m:ℕ) : 0<diagD m := by
  induction m with
  | zero=>decide
  | succ j ih=>exact Nat.mul_pos ih (by omega)
theorem diagRatio (m:ℕ) : (diagQ m:ℝ)=(diagN m:ℝ)/(diagD m:ℝ) := by
  induction m with
  | zero=>norm_num[diagN,diagD,diagQ]
  | succ j ih=>
    rw [diagQ,diagN,diagD,Rat.cast_mul,ih]
    unfold stepQ
    push_cast
    rw[div_mul_div_comm]

theorem ratio_formula {n d p' q':ℕ} (hd:0<d) (hq:0<q')
    (hh:(3159*293)*n*q'=(9859600*294)*d*p') :
    ((3159:ℝ)/9859600)*(293/294)*((n:ℝ)/d)=(p':ℝ)/q' := by
  have hr : ((3159:ℝ)*293)*n*q' = ((9859600:ℝ)*294)*d*p' := by exact_mod_cast hh
  have hp : (d:ℝ)≠0 := by exact_mod_cast hd.ne'
  have hq' : (q':ℝ)≠0 := by exact_mod_cast hq.ne'
  rw[div_mul_div_comm,div_mul_div_comm]
  apply (div_eq_div_iff (mul_ne_zero (by norm_num) hp) hq').2
  convert hr using 1 <;> ring

theorem coeff_exact : coeff=Real.sqrt ((p:ℝ)/q) := by
  have hit : (3159*293)*diagN 293*q=(9859600*294)*diagD 293*p := by decide
  have hv:=ratio_formula (denPos 293) (by decide : 0<q) hit
  have sq : coeff^2=(p:ℝ)/q := by
    rw[←hv]
    unfold coeff
    rw[mul_pow,mul_pow,div_pow,Real.sq_sqrt (by norm_num),Real.sq_sqrt (by norm_num),diag_square,
      diagRatio]
    ring
  have hs:(Real.sqrt ((p:ℝ)/q))^2=(p:ℝ)/q := Real.sq_sqrt (by positivity)
  have cp:0≤coeff := by unfold coeff;exact mul_nonneg (by positivity) (diag_positive _)
  have ps:= Real.sqrt_nonneg ((p:ℝ)/q)
  rw [←hs] at sq
  exact le_antisymm ((sq_le_sq₀ cp ps).mp sq.le) ((sq_le_sq₀ ps cp).mp sq.ge)

theorem coeff_box : fb.Holds B coeff := by
  rw[coeff_exact]
  have hq : 0<q:=by decide
  have lo : f^2*q≤B^2*p:=by decide
  have hi : B^2*p≤(f+1)^2*q:=by decide
  have hr:=sqrtRange hq lo hi
  simpa only [ZBox.Holds,fb,Int.cast_natCast,Int.cast_add,Int.cast_one,Nat.cast_add,Nat.cast_one] using hr

noncomputable def east293 (x:ℝ):ℝ:= (293:ℝ)*diagP 293*(Real.sin x)^292/Real.sqrt (293*294:ℝ)
def rowBox:ZBox:=mulOut B fb (plusB (powB B si₁ 292) (powB B si₂ 292))

/-- Actual positive half-sum east row 328, column 0 of the t=313 endpoint 313
for parity block 293–313. It is not an alias-free singleton. No external
rounding result is assumed; the kernel evaluates the two Taylor enclosures,
integer powers, rational coefficient, integer square roots and final comparisons. -/
theorem verifiedRow328Col0 :
    |Real.sqrt (3159/9859600:ℝ)*(east293 (θ a₁)+east293 (θ a₂))-
        (163905539144:ℝ)/S| < 1/(S:ℝ) := by
  have h₁:si₁.Holds B (Real.sin (θ a₁)):=sinInside (by decide) (by decide) (by decide) (by decide)
  have h₂:si₂.Holds B (Real.sin (θ a₂)):=sinInside (by decide) (by decide) (by decide) (by decide)
  have hb:(0:ℤ)<B:=by decide
  have hs:0<S:=by decide
  have all:rowBox.Holds B (coeff*((Real.sin (θ a₁))^292+(Real.sin (θ a₂))^292)) :=
    mulOut_sound hb coeff_box (plusB_sound (powB_sound hb h₁ 292) (powB_sound hb h₂ 292))
  have good:inside 163905539144 rowBox:=by decide
  have trueCell:=center_exact hb hs all good.1 good.2
  convert trueCell using 2
  unfold coeff east293
  ring
#print axioms verifiedRow328Col0
end SphereCert.Support.Seed313.Endpoint
