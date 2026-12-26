import SphericalDesigns.LatitudeDC.Check
namespace SphericalDesigns.Construction.BoxFFT.DC
open Finset Complex SphereCert.Support Real
open Latitude.Kernel
noncomputable section
def samples0(j:ℕ):ℂ:=Operator.period (exteriorActual true true (Operator.realRatio 0)) (ext_cont _ _ (inh 0)) ((j/1024:ℝ):AddCircle (1:ℝ))
def term(k j:ℕ):ℂ:=samples0 j*(root 1024^(-(k:ℤ)))^j
def raw(k j:ℕ):Box:=mulB B (leaf j) (rot ((k*j)%1024))
theorem term_ok (k j:ℕ)(hj:j<1024):Holds B (raw k j) (term k j):=by
 have eq:w 10^((k*j)%1024)=(root 1024^(-(k:ℤ)))^j:=by
  change w 10^((k*j)%2^10)=_;rw[modW,pow_mul];simp only[w,Nat.reducePow,zpow_neg,zpow_natCast,inv_pow]
 exact hmul bpos (widen (allData j hj) (ext_input true true 0 hj)) (eq ▸ rot_ok _ (Nat.mod_lt _ (by decide)))
def chunk(k b:ℕ):Box:=sumBoxes (fun j=>raw k (32*b+j)) 32
lemma chunk_ok {k b:ℕ}(hb:b<32):Holds B (chunk k b) (∑j∈range 32,term k (32*b+j)):=
 sum_ok 32 (fun j hj=>term_ok _ _ (by omega))
lemma blocks_sum(n:ℕ)(f:ℕ→ℂ):
 (∑i∈range (32*n),f i)=∑b∈range n,∑j∈range 32,f (32*b+j):=by
 induction n with
 | zero=>simp
 | succ n ih=>rw[Nat.mul_succ,Finset.sum_range_add,ih];symm;apply Finset.sum_range_succ
theorem collect(k:ℕ)(values:ℕ→Box)(ok:∀b<32, covers (chunk k b) (values b)):
 Holds B (normOut (sumBoxes values 32) 1024) 
 (Operator.sample (exteriorActual true true (Operator.realRatio 0)) (ext_cont _ _ (inh 0)) 1024 (k:ℤ)):=by
 have z:=sum_ok 32 (fun b hb=>widen (ok b hb) (chunk_ok hb))
 rw[←blocks_sum 32] at z
 exact norm_out z (by decide : 0<1024)
end
end SphericalDesigns.Construction.BoxFFT.DC
