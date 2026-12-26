import SphericalDesigns.SourceSolve954.Rows
import SphericalDesigns.SourceSolve954.SourceData
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
open Real Complex Finset Full
noncomputable section
set_option maxRecDepth 24000
set_option maxHeartbeats 1100000
/-- A north-only cap supported at the actual labels 0,…,124.  Negative
periodic shifts do not wrap onto another retained cap for 0≤r≤504. -/
def active (r k:ℤ):Prop:=0≤r-k ∧ r-k<125
instance(r k:ℤ):Decidable (active r k):=inferInstanceAs (Decidable (0≤r-k ∧ r-k<125))
def dataAt(r:ℤ)(c:Bool)(v:I250→ℝ)(k:ℤ):ℝ:=
 if h:active r k then v (northIx c (r-k).toNat (by rcases h with ⟨_,b⟩;omega)) else 0
theorem any_row {r:ℤ}(r0:0≤r)(r1:r≤504)(c:Bool)(v:I250→ℝ)(k:ℤ)(hk:k∈retained 125):
 liftInput r (northExtend v) c k=(dataAt r c v k:ℂ):=by
 have bound:=mem_Ico.mp hk;change -(125:ℤ)≤k ∧ k<125 at bound
 unfold liftInput lookupN dataAt
 by_cases nonneg:0≤r-k
 · have em:(r-k)%1009=r-k:=Int.emod_eq_of_lt nonneg (by omega)
   rw[em]
   by_cases hz:(r-k).toNat<middle 4+250
   · simp only[hz,↓reduceDIte];unfold given
     by_cases z:(r-k).toNat<125
     · have ha:active r k:=⟨nonneg,by omega⟩
       simp[z,ha,northIx,northExtend,sgn]
     · have ha:¬active r k:=by rintro ⟨_,h⟩;omega
       simp only[z,ha,↓reduceDIte];split <;>simp[sgn,northExtend]
   · have ha:¬active r k:=by rintro ⟨_,h⟩;have m:=g_id;omega
     simp only[hz,ha,↓reduceDIte,Complex.ofReal_zero]
 · have em:(r-k)%1009=r-k+1009:=by omega
   have hz:¬(r-k+1009).toNat<middle 4+250:=by have m:=g_id;omega
   have ha:¬active r k:=fun h=>nonneg h.1
   simp only[em,hz,ha,↓reduceDIte,Complex.ofReal_zero]
def dataWord(r:ℤ)(c:Bool)(v:Array ℤ)(k:ℤ):ℤ:=if active r k then v[(r-k).toNat+(if c then 0 else 125)]! else 0
def totalWord(r:ℤ)(a c:Bool)(v:Array ℤ):ℤ:=∑k∈retained 125,center (k+125).toNat a c*dataWord r c v k
lemma data_eq(r k:ℤ)(c:Bool)(v:Array ℤ):dataAt r c (sol v) k=(dataWord r c v k:ℝ)/10^12:=by
 unfold dataAt dataWord;split_ifs <;>simp_all[sol,northIx]
theorem finite_source_rows {r:ℤ}(r0:0≤r)(r1:r≤504)(c:Bool)(v:Array ℤ):
 approximateBody c r (sol v)=(((totalWord r c true v+totalWord r c false v):ℤ):ℂ)/(2^48*10^12):=by
 have each (b:Bool):finiteAct c b (liftInput r (northExtend (sol v)) b)=(totalWord r c b v:ℂ)/(2^48*10^12):=by
  unfold finiteAct totalWord;push_cast;simp only[sum_div]
  apply sum_congr rfl;intro k hk;rw[any_row r0 r1 b _ k hk,data_eq];unfold core;push_cast;ring
 unfold approximateBody;rw[each,each,←add_div,Int.cast_add]
theorem away_zero {r:ℤ}(r0:249≤r)(r1:r≤504)(c:Bool)(v:Array ℤ):
 approximateBody c r (sol v)=0:=by
 rw[finite_source_rows (by omega) r1]
 have wt (b:Bool):totalWord r c b v=0:=by
  apply sum_eq_zero;intro k hk
  have bound:=mem_Ico.mp hk;change -(125:ℤ)≤k ∧ k<125 at bound
  have ha:¬active r k:=by rintro ⟨_,h⟩;omega
  simp [dataWord,ha]
 simp[wt]
#print axioms finite_source_rows
#print axioms away_zero
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
