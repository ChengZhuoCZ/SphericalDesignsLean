import SphericalDesigns.TransitionPolarFactors
namespace SphericalDesigns.Construction.Transition
open Real Set
def poleS (i:Fin 4):ℚ:=![3/10,3,20,60] i
def poleOrd (i:Fin 4):ℕ:=![0,10,66,190] i
def poleC (i:Fin 4):ℚ:=![35/10000,9/1000,365/100000,44/10000] i
def outerV (i:Fin 4):ℚ:=![5/1000,5/1000,5/1000,35/100000] i
def coeffErr (i:Fin 4):ℚ:=![4/10^9,28/10^7,52/10^8,52/10^8] i
def cutoff (i:Fin 4):ℚ:=if i.val<3 then 1870 else 2160
def omegaV (i:Fin 4):ℚ:=if i.val<3 then 20/100 else 24/100
def loss (i:Fin 4):ℚ:=if i.val<3 then 2/10^6 else 21/10000
def piLo:ℚ:=3141592/1000000
def beta (i:Fin 4):ℚ:=4*poleS i/piLo*((poleS i)^(poleOrd i)/(poleOrd i).factorial)^2
def weight0 (i:Fin 4):ℚ:=poleS i * (1-(poleS i/950)^2/6)
def poleCost (i:Fin 4):ℚ:=1/((1-beta i)*weight0 i)
def centralCost (i:Fin 4):ℚ:=1/((1-beta i)*800)
def errorLedger (i:Fin 4):ℚ:=
  4*inflation*(coeffErr i*(2*cutoff i+1)*inflation/piLo +1/10^7)+4*omegaV i*loss i
def g1 (i:Fin 4):Fin 4:=if i.val<3 then 0 else 2
def g2 (i:Fin 4):Fin 4:=if i.val<3 then 1 else 3
def mult (i:Fin 4):ℚ:=if i.val<3 then 0 else 1
def polarized (i:Fin 4):ℚ:=poleC i*σ (g1 i)-mult i*outerV i/σ (g2 i)-errorLedger i*poleCost i
def central (i:Fin 4):ℚ:=106/1000*(98/100)^2*omegaV i-2*outerV i/σ (g2 i)-errorLedger i*centralCost i
set_option maxRecDepth 10000
private theorem cheap (i:Fin 4):0≤errorLedger i ∧ 17/10000 <polarized i ∧ 17/10000 <central i:=by fin_cases i <;> decide +kernel
/-- Exact four-case comparison, using universal (not center-sampled) scalar
sinc factors. This closes arithmetic *only once* the two localized estimates
and their doubling/overlap accounting bound the real terms. -/
theorem localized_to_global (i:Fin 4){Dp Dc I E:ℝ}(hp:0≤Dp)(hc:0≤Dc)
    (budget:I≤(poleCost i:ℝ)*Dp+(centralCost i:ℝ)*Dc)
    (localEstimate:((poleC i*σ (g1 i)-mult i*outerV i/σ (g2 i):ℚ):ℝ)*Dp+
      (((106/1000*(98/100)^2*omegaV i-2*outerV i/σ (g2 i)):ℚ):ℝ)*Dc-(errorLedger i:ℝ)*I≤E):
    17/10000*(Dp+Dc)≤E:=by
  obtain ⟨ep,pp,cc⟩:=cheap i
  have e:(0:ℝ)≤(errorLedger i:ℝ):=by exact_mod_cast ep
  have p:= (Rat.cast_lt (K:=ℝ)).2 pp;have c:=(Rat.cast_lt (K:=ℝ)).2 cc
  unfold polarized at p;unfold central at c;push_cast at p c localEstimate
  have b:=mul_le_mul_of_nonneg_left budget e
  have u:=mul_le_mul_of_nonneg_right p.le hp
  have v:=mul_le_mul_of_nonneg_right c.le hc
  nlinarith only [b,u,v,localEstimate]
end SphericalDesigns.Construction.Transition
