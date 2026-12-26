import SphericalDesigns.AdditionRotation
import SphericalDesigns.PolarGeometry

open Polynomial
open scoped BigOperators
namespace SphericalDesigns.Polar
noncomputable section

def turnZ (w:ℂ) (hw:w≠0) (p:Dir) : Dir where
  u:=w*p.u
  v:=w⁻¹*p.v
  z:=p.z
  unit:=by calc
    w*p.u*(w⁻¹*p.v)=(w*w⁻¹)*(p.u*p.v):=by ring
    _=_:=by rw[mul_inv_cancel₀ hw,one_mul,p.unit]

def north : Dir := ⟨0,0,1,by norm_num⟩
def meridian (θ:ℝ) : Dir := ⟨(Real.sin θ:ℂ),(Real.sin θ:ℂ),(Real.cos θ:ℂ),by
  linear_combination complex_pyth θ⟩

@[ext] lemma Dir.ext_uvw {p q:Dir} (hu:p.u=q.u) (hv:p.v=q.v) (hz:p.z=q.z):p=q:=by
  cases p;cases q;congr

lemma fm_turnZ (w:ℂ) (hw:w≠0) (p:Dir) (l m:ℕ) (b:Bool):
    fm (turnZ w hw p) l m b =(if b then w^m else (w⁻¹)^m)*fm p l m b := by
  cases b <;> simp [fm,solidMode,turnZ,mul_pow,mul_assoc]

lemma kernel_turnZ (w:ℂ) (hw:w≠0) (p q:Dir) (l:ℕ):
    fullKernel l (turnZ w hw p) (turnZ w hw q)=fullKernel l p q := by
  unfold fullKernel
  simp only [fm_turnZ,ite_true,ite_false,pow_zero,one_mul]
  congr 1
  apply Finset.sum_congr rfl
  intro j _
  unfold mixedMode
  simp [fm_turnZ,inv_pow]
  field_simp <;> ring_nf <;> simp

lemma northKernel (p:Dir) (l:ℕ):fullKernel l p north=(legendre l).eval p.z := by
  simp [fullKernel,mixedMode,fm,solidMode,north,legD,legendre_at_one]

lemma meridian_to_north (θ:ℝ):turnY (meridian θ) (-θ)=north:=by
  ext <;> simp [turnY,yX,yZ,Dir.x,Dir.iy,meridian,north] <;>
    first | (ring;done) | linear_combination Complex.cos_sq_add_sin_sq (θ:ℂ)

def cDot (p q:Dir):ℂ:=p.z*q.z+(p.u*q.v+p.v*q.u)/2

lemma turnZ_inv (w:ℂ) (hw:w≠0) (p:Dir):
    turnZ w⁻¹ (inv_ne_zero hw) (turnZ w hw p)=p :=by
  ext <;> simp [turnZ,←mul_assoc,hw]

/-- Genuine finite addition formula. It holds even for a complex longitude
parameter; the second point must have a real polar angle. -/
theorem addition_meridian (p:Dir) (l:ℕ) (θ:ℝ) (w:ℂ) (hw:w≠0):
    fullKernel (l+1) p (turnZ w hw (meridian θ))=
    (legendre (l+1)).eval (cDot p (turnZ w hw (meridian θ))) := by
  rw[←kernel_turnZ w⁻¹ (inv_ne_zero hw) p (turnZ w hw (meridian θ)), turnZ_inv]
  rw[←kernel_turnY l _ _ (-θ),meridian_to_north,northKernel]
  congr 1
  simp [cDot,turnY,yZ,Dir.x,turnZ,meridian]
  ring


def pointDir (p:Sphere2):Dir := ⟨plus p, minus p, coord 2 p,
    congrArg (fun f:C(Sphere2,ℂ)=>f p) plus_minus⟩

/-- Parametrization also covers both poles; no division by a vanishing radius. -/
lemma pointDir_chart (p:Sphere2) : ∃ (θ:ℝ) (w:ℂ) (hw:w≠0),pointDir p=turnZ w hw (meridian θ) :=by
  let z:=coordinate 2 p
  let θ:=Real.arccos z
  have hs:=coords_sq p
  have hz1:-1≤z:=by dsimp[z];nlinarith [sq_nonneg (coordinate 0 p),sq_nonneg (coordinate 1 p)]
  have hz2:z≤1:=by dsimp[z];nlinarith [sq_nonneg (coordinate 0 p),sq_nonneg (coordinate 1 p)]
  have hcos:Real.cos θ=z:=Real.cos_arccos hz1 hz2
  have hxy:(coordinate 0 p)^2+(coordinate 1 p)^2=(Real.sin θ)^2:=by
    have h:=Real.sin_sq_add_cos_sq θ;rw[hcos] at h;dsimp[z] at h;linarith
  have hu:(pointDir p).u*(pointDir p).v=(Real.sin θ:ℂ)^2:=by
    rw[(pointDir p).unit];change 1-(z:ℂ)^2=_
    rw[←hcos];linear_combination -(complex_pyth θ)
  by_cases hp:Real.sin θ=0
  · have hx:coordinate 0 p=0:=by rw[hp] at hxy;nlinarith [sq_nonneg (coordinate 1 p)]
    have hy:coordinate 1 p=0:=by rw[hp,hx] at hxy;nlinarith
    refine ⟨θ,1,one_ne_zero,?_⟩
    ext
    · change (coordinate 0 p:ℂ)+Complex.I*(coordinate 1 p:ℂ)=1*(Real.sin θ:ℂ)
      simp[hx,hy,hp]
    · change (coordinate 0 p:ℂ)-Complex.I*(coordinate 1 p:ℂ)=(1:ℂ)⁻¹*(Real.sin θ:ℂ)
      simp[hx,hy,hp]
    · change (z:ℂ)=(Real.cos θ:ℂ);exact_mod_cast hcos.symm
  · have hn:(Real.sin θ:ℂ)≠0:=Complex.ofReal_ne_zero.mpr hp
    have hpU:(pointDir p).u≠0:=by intro h;rw[h,zero_mul] at hu;exact (pow_ne_zero 2 hn) hu.symm
    let w:ℂ:=(pointDir p).u/(Real.sin θ:ℂ)
    refine ⟨θ,w,div_ne_zero hpU hn,?_⟩
    ext
    · change (pointDir p).u=(pointDir p).u/(Real.sin θ:ℂ)*(Real.sin θ:ℂ)
      field_simp
    · change (pointDir p).v=((pointDir p).u/(Real.sin θ:ℂ))⁻¹*(Real.sin θ:ℂ)
      rw[inv_div];field_simp;linear_combination hu
    · change (z:ℂ)=(Real.cos θ:ℂ);exact_mod_cast hcos.symm

theorem actualAddition (p q:Sphere2) (l:ℕ):
    fullKernel (l+1) (pointDir p) (pointDir q)=
    (legendre (l+1)).eval (cDot (pointDir p) (pointDir q)) :=by
  obtain ⟨θ,w,hw,h⟩:=pointDir_chart q
  rw[h]
  exact addition_meridian _ _ _ _ _

end
end SphericalDesigns.Polar
