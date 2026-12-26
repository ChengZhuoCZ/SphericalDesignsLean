import SphericalDesigns.DyadicInterval
import SphericalDesigns.Interval.TrigonometricEnclosure

namespace SphereCert.Support

def plusB (a b : ZBox) : ZBox := ⟨a.lo+b.lo,a.hi+b.hi⟩
def negB (a : ZBox) : ZBox := ⟨-a.hi,-a.lo⟩
def intMulB (a : ZBox) (k : ℤ) : ZBox :=
  if 0≤k then ⟨a.lo*k,a.hi*k⟩ else ⟨a.hi*k,a.lo*k⟩

theorem plusB_sound {s:ℤ} {a b : ZBox} {x y : ℝ}
    (hx : a.Holds s x) (hy : b.Holds s y) : (plusB a b).Holds s (x+y) := by
  simpa [ZBox.Holds,plusB,mul_add] using And.intro (add_le_add hx.1 hy.1) (add_le_add hx.2 hy.2)

theorem negB_sound {s:ℤ} {a : ZBox} {x:ℝ} (hx : a.Holds s x) :
    (negB a).Holds s (-x) := by
  simpa [ZBox.Holds,negB] using And.intro (neg_le_neg hx.2) (neg_le_neg hx.1)

theorem intMulB_sound {s:ℤ} {a:ZBox} {x:ℝ} (k:ℤ) (h : a.Holds s x) :
    (intMulB a k).Holds s (x*(k:ℝ)) := by
  by_cases hk : 0≤k
  · have hk' : (0:ℝ)≤k := by exact_mod_cast hk
    simpa [intMulB,hk,ZBox.Holds,mul_assoc] using And.intro
      (mul_le_mul_of_nonneg_right h.1 hk') (mul_le_mul_of_nonneg_right h.2 hk')
  · have hk' : (k:ℝ)≤0 := by exact_mod_cast (le_of_not_ge hk)
    simpa [intMulB,hk,ZBox.Holds,mul_assoc] using And.intro
      (mul_le_mul_of_nonpos_right h.2 hk') (mul_le_mul_of_nonpos_right h.1 hk')

def monoBox (s:ℤ) (a:ZBox) : ℕ → ZBox
  | 0 => ⟨s,s⟩
  | n+1 => divPos (mulOut s (monoBox s a n) a) (((n+1:ℕ):ℤ))

theorem monoBox_sound {s:ℤ} {a:ZBox} {x:ℝ} (hs : 0<s) (h : a.Holds s x) (n:ℕ) :
    (monoBox s a n).Holds s (x^n / (n.factorial:ℝ)) := by
  induction n with
  | zero => simp [monoBox,ZBox.Holds]
  | succ n ih =>
    have hh := divPos_sound (d:=(((n+1:ℕ):ℤ))) (by positivity)
      (mulOut_sound hs ih h)
    convert hh using 1
    simp only [pow_succ,Nat.factorial_succ,Nat.cast_mul,Nat.cast_add,Nat.cast_one,Int.cast_add,Int.cast_one,Int.cast_natCast]
    have ff : (0:ℝ)<n.factorial := by exact_mod_cast Nat.factorial_pos n
    have nn : (0:ℝ)<n+1 := by positivity
    field_simp [ne_of_gt ff,ne_of_gt nn]
    <;> ring

def polyBox (s:ℤ) (a:ZBox) (c:ℕ→ℤ) : ℕ → ZBox
  | 0 => intMulB (monoBox s a 0) (c 0)
  | n+1 => plusB (polyBox s a c n) (intMulB (monoBox s a (n+1)) (c (n+1)))

theorem polyBox_sound {s:ℤ} {a:ZBox} {x:ℝ} (hs : 0<s) (h : a.Holds s x) (c:ℕ→ℤ) (n:ℕ) :
    (polyBox s a c n).Holds s (polyReal c n x) := by
  induction n with
  | zero => simpa [polyBox,polyReal] using intMulB_sound (c 0) (monoBox_sound hs h 0)
  | succ n ih =>
    have eq : polyReal c (n+1) x = polyReal c n x+
        (x^(n+1)/((n+1).factorial:ℝ))*(c (n+1):ℝ) := by
      simp only [polyReal,Finset.sum_range_succ]
    rw [eq];exact plusB_sound ih (intMulB_sound _ (monoBox_sound hs h _))

def padOne (a:ZBox) : ZBox := ⟨a.lo-1,a.hi+1⟩

theorem padOne_sound {b:ℕ} {a:ZBox} {x y:ℝ} (hb:0<b)
    (hx : a.Holds b x) (h : |y-x|≤1/(b:ℝ)) : (padOne a).Holds b y := by
  have hb' : (0:ℝ)<b := by exact_mod_cast hb
  have ht := (le_div_iff₀ hb').mp h
  have h1 : -1 ≤ (b:ℝ)*(y-x) ∧ (b:ℝ)*(y-x)≤1 := by
    apply abs_le.mp; simpa [abs_mul,abs_of_pos hb',mul_comm] using ht
  rcases hx with ⟨l,u⟩
  simp only [ZBox.Holds,padOne,Int.cast_sub,Int.cast_one,Int.cast_add,Int.cast_natCast] at *
  constructor <;> nlinarith [h1.1,h1.2]

/-- Fully executable integer Taylor evaluator encloses the true real-valued sin and cos.
Its arguments are a precision and cutoff checked by an integer inequality, plus the
input angle box. No numerics, transcendental approximation, or evaluation axiom is assumed. -/
theorem verifiedTrig {b n:ℕ} {a:ZBox} {x:ℝ} (hb:0<b) (ha:a.Holds b x)
    (hx:0<x) (h4:x≤4) (hcut:4^(n+1)*b≤(n+1).factorial) :
    (padOne (polyBox b a (fun k => (trigSigns k).1) n)).Holds b (Real.sin x) ∧
    (padOne (polyBox b a (fun k => (trigSigns k).2) n)).Holds b (Real.cos x) := by
  have bb : (0:ℤ)<b := by exact_mod_cast hb
  have h := sinCos_dyadic_error hx h4 hb hcut
  exact ⟨padOne_sound hb (polyBox_sound bb ha _ n) h.1, padOne_sound hb (polyBox_sound bb ha _ n) h.2⟩

/-- A high-precision box fits inside the open one-ulp ball around the lower-precision center q/R. -/
theorem center_exact {B R q:ℤ} (hp:0<B) (hr:0<R) {a:ZBox} {x:ℝ} (ha:a.Holds B x)
    (hl:(q-1)*B<R*a.lo) (hu:R*a.hi<(q+1)*B) : |x-(q:ℝ)/R|<1/(R:ℝ) := by
  have b : (0:ℝ)<B := by exact_mod_cast hp
  have r : (0:ℝ)<R := by exact_mod_cast hr
  have l : ((q:ℝ)-1)*B<R*(a.lo:ℝ) := by exact_mod_cast hl
  have u : (R:ℝ)*a.hi<((q:ℝ)+1)*B := by exact_mod_cast hu
  have l' := l.trans_le (mul_le_mul_of_nonneg_left ha.1 r.le)
  have u' := (mul_le_mul_of_nonneg_left ha.2 r.le).trans_lt u
  rw [show (R:ℝ)*((B:ℝ)*x)=(R*x)*B by ring] at l' u'
  replace l' := (mul_lt_mul_iff_left₀ b).mp l'
  replace u' := (mul_lt_mul_iff_left₀ b).mp u'
  rw [abs_lt];constructor
  · field_simp [ne_of_gt r];linarith
  · field_simp [ne_of_gt r];linarith

#print axioms verifiedTrig
#print axioms center_exact
end SphereCert.Support
