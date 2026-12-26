import SphericalDesigns.PolarSeedSymmetry
import SphericalDesigns.LatitudeNonlinearGrid
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid.C954
open Complex Real BoxFFT
noncomputable section
set_option maxHeartbeats 1300000
abbrev αr : ℚ:=1009/954
def idx(j:ℕ):ℤ:=if j<512 then j else (j:ℤ)-1024
theorem index_eq(j:ℕ):(centered j:ℝ)=(idx j:ℝ)/1024:=by unfold centered idx;split_ifs <;>push_cast <;>ring
def phys(j:ℝ):ℂ:=gRaw 954 (αr:ℝ) (j/(αr:ℝ))
def unblended(s:Bool)(x:ℝ):ℂ:=component s (pairAt (αr:ℝ) x phys)
def narrowInput(s:Bool)(cell:ℤ→Box)(j:ℕ):Box:=
 let a:=αr;let t:=centered j;let r:=idx j
 addB (realScale (rq (qblend t)) (linPart s a t (cell r) (cell (r-1024))))
     (realScale (rq (1-qblend t)) (linPart s a (t+1) (cell (r+1024)) (cell r)))
theorem blend_bound(s:Bool)(cell:ℤ→Box)(good:∀k:ℤ,k.natAbs<1537→
  Holds B (cell k) (gRaw 954 (αr:ℝ) ((k:ℝ)/1024)))(j:ℕ)(jh:j<1024):
 Holds B (narrowInput s cell j) (Operator.blendF (unblended s) (centered j)):=by
 let a:=αr;let t:=centered j;let r:=idx j
 have hidx:-(512:ℤ)≤r ∧ r<512:=by dsimp[r,idx];split_ifs <;>omega
 have n(k:ℤ)(hk: -1537<k ∧ k<1537):k.natAbs<1537:=by omega
 have h0:=good r (n _ (by omega))
 have hm:=good (r-1024) (n _ (by omega))
 have hp:=good (r+1024) (n _ (by omega))
 have eq:(t:ℝ)=(r:ℝ)/1024:=index_eq j
 have an:(a:ℝ)≠0:=by norm_num[a,αr]
 have ev (v:ℝ):phys ((a:ℝ)*v)=gRaw 954 (a:ℝ) v:=by unfold phys;congr 1;change (a:ℝ)*v/(a:ℝ)=v;field_simp <;> ring
 have evm (v:ℝ):phys ((a:ℝ)*v-a)=gRaw 954 (a:ℝ) (v-1):=by rw[show (a:ℝ)*v-a=a*(v-1) by ring,ev]
 have z:Holds B (cell r) (phys ((a:ℝ)*t)):=by rw[ev,eq];exact h0
 have m:Holds B (cell (r-1024)) (phys ((a:ℝ)*t-a)):=by rw[evm,eq];convert hm using 2 <;>push_cast <;>ring
 have p:Holds B (cell (r+1024)) (phys ((a:ℝ)*((t+1:ℚ):ℝ))):=by rw[ev];push_cast;rw[eq];convert hp using 2 <;>push_cast <;>ring
 have zz:Holds B (cell r) (phys ((a:ℝ)*((t+1:ℚ):ℝ)-a)):=by rw[evm];push_cast;simpa only[add_sub_cancel_right,eq] using h0
 have den:0<(denCell a).lo:=by decide +kernel
 have tz:=cent_rng jh
 have ap:(0:ℝ)<(a:ℝ) ∧ (a:ℝ)≤2:=by norm_num[a,αr]
 have h1:|((a/2:ℚ):ℝ)|≤4:=by norm_num[a,αr]
 have cap(v:ℚ)(h:|(v:ℝ)|≤2):|((a*v/2:ℚ):ℝ)|≤4:=by
   push_cast;rw[abs_div,abs_mul,abs_of_pos ap.1,abs_of_pos (by norm_num:0<(2:ℝ))]
   apply (div_le_iff₀ (by norm_num:0<(2:ℝ))).mpr;exact (mul_le_mul ap.2 h (abs_nonneg _) (by norm_num)).trans (by norm_num)
 have t0:|(t:ℝ)|≤2:=abs_le.mpr (by change -(1/2:ℝ)≤(t:ℝ) ∧ (t:ℝ)≤1/2 at tz;constructor <;>linarith)
 have tp:|((t+1:ℚ):ℝ)|≤2:=by push_cast;apply abs_le.mpr;change -(1/2:ℝ)≤(t:ℝ) ∧ (t:ℝ)≤1/2 at tz;constructor <;>linarith
 have tm:|((t-1:ℚ):ℝ)|≤2:=by push_cast;apply abs_le.mpr;change -(1/2:ℝ)≤(t:ℝ) ∧ (t:ℝ)≤1/2 at tz;constructor <;>linarith
 have l:=lin_ok s a t z m den h1 (cap _ t0) (cap _ tm)
 have ln:=lin_ok s a (t+1) p zz den h1 (cap _ tp) (by simpa using cap _ t0)
 have w:=rq_sound (qblend t);rw[qblend_eq] at w
 have v:=rq_sound (1-qblend t);push_cast at v;rw[qblend_eq] at v
 simpa only[a,t,r,narrowInput,Operator.blendF,unblended,Rat.cast_add,Rat.cast_one] using hadd (realScale_ok w l) (realScale_ok v ln)
#print axioms blend_bound
end
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid.C954
