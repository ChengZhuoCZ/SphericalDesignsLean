import SphericalDesigns.FourierFilter
import SphericalDesigns.EndpointInverse
namespace SphericalDesigns.Construction
noncomputable section

def reflected (r u:ℝ) (X Y:ℂ):ℂ :=
  -(Real.cos (r*u):ℂ)*X+Complex.I*(Real.sin (r*u):ℂ)/r*Y

/-- The closed-form two-by-two exterior reflection-transfer multiplier, before
smoothing. The sign change of the half-step phase at the second frequency
is essential. All variables and both signs of u,p are allowed. -/
theorem rawExterior {r u p:ℝ} (hr:r≠0) (hd:Real.sin (r*(u-p))≠0) (phase X Y:ℂ) :
  let xy:=twoInverse r u p (phase*reflected r u X Y) ((-phase)*reflected r p X Y)
  let d:ℂ:=Real.sin (r*(u-p))
  let b:=r*(u+p)
  xy=⟨phase/d*((Real.sin b:ℂ)*X+Complex.I*((Real.cos b:ℂ)-Real.cos (r*(u-p)))/r*Y),
      phase/d*(Complex.I*r*((Real.cos b:ℂ)+Real.cos (r*(u-p)))*X+(Real.sin b:ℂ)*Y)⟩ :=by
  have hc : (Real.sin (r*(u-p)):ℂ)≠0:=Complex.ofReal_ne_zero.mpr hd
  have rc:(r:ℂ)≠0:=Complex.ofReal_ne_zero.mpr hr
  dsimp only[twoInverse,reflected]
  rw[show r*(u+p)=r*u+r*p by ring,Real.sin_add,Real.cos_add,show Real.cos (r*(u-p))=
      Real.cos (r*u)*Real.cos (r*p)+Real.sin (r*u)*Real.sin (r*p) by rw[mul_sub,Real.cos_sub]]
  push_cast
  apply Prod.ext
  · dsimp;field_simp [hc,rc] <;>ring
  · dsimp;field_simp [hc,rc]
    ring_nf
    simp [Complex.I_sq]
    <;>ring

/-- Elimination of an exterior block produces a physical correction that
has the same observable moments, without assuming linear independence of
the tests. Direct identity underlying (3). -/
theorem physical_correction {I E H:Type*} [NormedAddCommGroup I] [NormedSpace ℝ I]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup H] [NormedSpace ℝ H]
    (D:I→L[ℝ]H) (B:E→L[ℝ]H) (C:E→L[ℝ]I) (A R:E→L[ℝ]E)
    (repl:∀v,B v=D (C v)+B (A v)) (inverse:(1-A)*R=1) (i:I) (e:E) :
    D (i+C (R e)) = D i+B e :=by
  have he := congrArg (fun J:E→L[ℝ]E=>J e) inverse
  change R e-A (R e)=e at he
  have de := repl (R e)
  have hbe:B e = B (R e)-B (A (R e)) :=by calc
    _ = B (R e-A (R e)) :=congrArg B he.symm
    _ = _ :=map_sub .. 
  rw[map_add,hbe,de];abel

end
end SphericalDesigns.Construction
