import SphericalDesigns.Bridge.Regular
import SphericalDesigns.Bridge.Pulse
import SphericalDesigns.LatitudeMassGrid

/-! Reduced trigonometric expressions for the periodized kernels.
The only dependence on a apart from a scalar factor is through sin(a t)
and cos(a t). Power k stands for physical order k+1. -/
namespace SphericalDesigns.Construction.Stencil
open Real Latitude Kernel Characteristic Pulse BoxFFT Bridge
open Complex (I)
noncomputable section
set_option maxHeartbeats 1400000

inductive Kind where
  | exterior (c : Bool)
  | power (k : Fin 15)
  | mass
  | pulse
deriving DecidableEq, Repr

def factor (a h : ℝ) : Kind → ℝ
  | .exterior _ => 1/sin (a/2)
  | .power k => a^k.val/sin (a/2)
  | .mass => h/sin (a/2)
  | .pulse => 1

def actual (a h : ℝ) : Kind → Bool → ℝ → ℂ
  | .exterior c => exteriorFn a c
  | .power k => powerFn a k.val
  | .mass => massFn a h
  | .pulse => pulseFn a

abbrev Trig := Bool → ℝ → ℝ
def wave (a : ℝ) : Trig := fun s t => tc s (a*t)

def outside (f : Trig) (s c : Bool) (x : ℝ) :=
  if s=c then f true (x-1/2)
  else if s then 2*(f false (x-1/2)-f false (1/2))
  else (f false (x-1/2)+f false (1/2))/2

def outerTerm (f : Trig) (s c : Bool) (x : ℝ) :=
  parityI s c * (phiP x * (outside f s c x:ℂ))

def order (f : Trig) (s : Bool) (n : ℕ) (x : ℝ) :=
  basePref s * ((f s (x/2):ℂ) * Kernel.source n (x-1) -
                (f s ((x-1)/2):ℂ) * Kernel.source n x)

def mixA (f : Trig) (s : Bool) (x : ℝ) := (f s (x-1/2)+f s (1/2))/2
def mixB (f : Trig) (s : Bool) (x : ℝ) :=
  (f s (x-1/2)+(if s then -f s (1/2) else f s (1/2)))/2

def rounding (f : Trig) (s : Bool) (x : ℝ) :=
  basePref s*((mixA f s x:ℂ)*tauFun (x-1) - (mixB f s x:ℂ)*tauFun x)

def window (x : ℝ) := max (1-(x/D)^2) 0 ^ 12
def anchor (f : Trig) (s : Bool) (x : ℝ) :=
  (window x:ℂ)*W (2*π*8) x *
    ((if s then -2*I else 1)*(f s (x/2):ℂ))

def inner (f : Trig) (s : Bool) (x : ℝ) : Kind → ℂ
  | .exterior c => outerTerm f s c x
  | .power k => order f s k.val x
  | .mass => rounding f s x
  | .pulse => anchor f s x

def reduced (f : Trig) (s : Bool) (x : ℝ) (l : Kind) : ℂ :=
  if l = .pulse then anchor f s x else Operator.blendF (fun u => inner f s u l) x

lemma out_identity (s c : Bool) (a x : ℝ) : outside (wave a) s c x = atom s c a x := by
  simp only [outside,wave,tc,atom,mul_one_div,Bool.false_eq_true,ite_false,ite_true]

lemma ext_identity (s c : Bool) (a h x : ℝ) (d : sin (a/2) ≠ 0) :
    actual a h (.exterior c) s x = (factor a h (.exterior c):ℂ)*outerTerm (wave a) s c x := by
  rw [actual,exteriorFn,external_atom _ _ _ _ d,factor,outerTerm,out_identity]
  push_cast;ring

lemma order_identity (s : Bool) (k : Fin 15) (a h x : ℝ) :
    actual a h (.power k) s x = (factor a h (.power k):ℂ)*order (wave a) s k.val x := by
  have z : 1/2*(a*x-(a*x-a)) = a/2 := by ring
  have y : 1/2*(a*x-a) = a*((x-1)/2) := by ring
  have w : 1/2*(a*x) = a*(x/2) := by ring
  simp only [actual,powerFn,request,pairAt,twoInverse,z,y,w,order,wave,Kernel.source,factor]
  rw [show a*x-a=a*(x-1) by ring]
  cases s <;> simp only [basePref,tc,component,Bool.false_eq_true,ite_false,ite_true]
  all_goals push_cast; simp only [mul_pow];ring

lemma mix_identity (s : Bool) (a x : ℝ) :
    mixA (wave a) s x = cos (a*(x-1)/2)*tc s (a*x/2) ∧
    mixB (wave a) s x = cos (a*x/2)*tc s (a*(x-1)/2) := by
  have p : a*(x-1/2) = a*x/2+a*(x-1)/2 := by ring
  have m : a*(1/2) = a*x/2-a*(x-1)/2 := by ring
  cases s <;> simp only [mixA,mixB,wave,tc,Bool.false_eq_true,ite_true,ite_false,p,m,
    Real.cos_add,Real.cos_sub,Real.sin_add,Real.sin_sub] <;> constructor <;> ring

lemma mass_identity (s : Bool) {a : ℝ} (h x : ℝ) (p : 0 < a) :
    actual a h .mass s x = (factor a h .mass:ℂ)*rounding (wave a) s x := by
  rw [actual,massFn,request,←massBody_ident s p h x,rounding,
    (mix_identity s a x).1,(mix_identity s a x).2,factor,massBody,mul_assoc]

lemma pulse_identity (s : Bool) (a x : ℝ) : compactPulse (!s) a x = anchor (wave a) s x := by
  rw [positive_pulse,anchor,window,show a/2*x=a*(x/2) by ring]
  cases s <;> simp [wave,tc]

lemma as_reduced (s : Bool) {a : ℝ} (h : ℝ) (l : Kind) (p : 0 < a)
    (d : sin (a/2) ≠ 0) {x : ℝ} (hx : x ∈ Set.Icc (-(1/2):ℝ) (1/2)) :
    symbol (actual a h l) x s = (factor a h l:ℂ)*reduced (wave a) s x l := by
  cases l with
  | pulse => simp only [actual,pulse_eq a s hx,pulse_identity,factor,Complex.ofReal_one,
      one_mul,reduced,ite_true]
  | exterior c =>
    simp only [symbol,Operator.blendF,ext_identity _ _ _ _ _ d,reduced,reduceCtorEq,ite_false,inner]
    ring
  | power k =>
    simp only [symbol,Operator.blendF,order_identity,reduced,reduceCtorEq,ite_false,inner]
    ring
  | mass =>
    simp only [symbol,Operator.blendF,mass_identity _ _ _ p,reduced,reduceCtorEq,ite_false,inner]
    ring

end
end SphericalDesigns.Construction.Stencil
