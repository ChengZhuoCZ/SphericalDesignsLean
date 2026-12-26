import SphericalDesigns.SignedSamples
namespace SphericalDesigns.Construction.Transition
def rhoNums : Array ℕ := #[26670,81866,238942,79532,19246,96361,516119,190532,16496,115427,995000,544381,34616,171151,929127,38273,34347,87858,920652,330092,234428,85951,611479,214135,22505,111777,723059,84125,14778,102537,805267,63072,13695,102920,995000,45431,13545,111484,995000,40857,14476,118175,995000,41580,20203,129611,995000,49729,39986,120677,995000,91077,37008,148501,995000,204084,44394,242506,995000,41614,284741,112682,995000,70582,30170,93137,995000,38898,17605,86998,995000,35838,14146,79773,995000,36238,12718,71976,995000,39798,12577,64637,995000,51463,20445,58748,995000,99022,217588,54497,888525,205750,253655,51566,752159,59957,184704,49583,627244,34430,104931,47904,517872,25739,59939,46217,436444,22173,56794,44416,395973,21111,82306,42479,387276,22383,119148,40635,386559,27341,150276,38929,380987,42874,172544,37455,367247,94811,179980,36308,345352,64791]
def rhoIx (d:Fin 33)(j i:Fin 2):ℕ := 4*d.val+2*j.val+i.val
def proposed (d:Fin 33)(j i:Fin 2):ℚ:= (rhoNums[rhoIx d j i]!:ℚ)/1000000
def usesNew (m:ℕ):Bool:=decide ((1≤m ∧ m≤7) ∨ m=9)
private theorem raw_checked : ∀d:Fin 33,∀j i:Fin 2, 12577/1000000 ≤ proposed d j i ∧ proposed d j i ≤995/1000:=by decide +kernel
def selected (m:ℕ)(d:Fin 33)(j i:Fin 2)(old:ℚ):ℚ:=
  if usesNew m then proposed d j i else old
/-- The 132 physically indexed fractions are all internal Young parameters;
the two unchanged modes retain their former choices, not an unchecked new certificate. -/
theorem selected_range (m:ℕ)(d:Fin 33)(j i:Fin 2){old:ℚ}(hold:0<old ∧ old<1):
    0<selected m d j i old ∧ selected m d j i old<1:=by
  unfold selected;split
  · obtain ⟨a,b⟩:=raw_checked d j i;constructor <;> linarith
  · exact hold
theorem retained_eight_ten (d:Fin 33)(j i:Fin 2)(old:ℚ):
  selected 8 d j i old=old ∧ selected 10 d j i old=old:=by simp[selected,usesNew]
theorem selected_signed_sample {E α:Type*}[NormedAddCommGroup E][InnerProductSpace ℝ E]
    (degree:ℕ)(level:Fin 33)(gradient parity:Fin 2){old:ℚ}(oldok:0<old ∧ old<1)
    (s:Finset α)(h f:α→ℝ)(a e:E)(q g W:ℝ)(hh:∀i∈s,0≤h i)
    (he:‖e‖≤(∑i∈s,h i*|f i|)+q*g):
    let ρ:ℝ:=selected degree level gradient parity old
    (W-ρ*|W|)*‖a‖^2 - (|W|/ρ-W)*((∑i∈s,h i)/0.999*(∑i∈s,h i*(f i)^2)+q^2/0.001*g^2)
      ≤ W*‖a+e‖^2:=by
  have p:=(selected_range degree level gradient parity oldok)
  exact SphericalDesigns.signed_taylor_sample_lower s h f a e q g W _
    (by exact_mod_cast p.1) (by exact_mod_cast p.2.le) hh he
end SphericalDesigns.Construction.Transition
