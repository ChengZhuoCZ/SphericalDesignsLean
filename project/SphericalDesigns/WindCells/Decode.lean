import SphericalDesigns.WindCells.Affine
namespace SphericalDesigns.Mask
def decode (h:ℤ):ℕ→ℤ→ZWord
 | 0,_=>[]
 | n+1,z=>((z+h)%(2*h)-h)::decode h n ((z+h)/(2*h))
theorem decode_correct (h:ℤ)(p:ZWord)(sm:size p<h):
 decode h p.length (zeval (2*h) p)=p:=by
 induction p with
 | nil=>rfl
 | cons a t ih=>
  have k: |a|+size t<h:=sm
  have hs:=size_nonneg t;have ap:=abs_nonneg a
  have lo:0≤a+h:=by linarith[neg_le_abs a]
  have hi:a+h<2*h:=by linarith[le_abs_self a]
  have bp:2*h≠0:=by omega
  change ((a+2*h*zeval (2*h) t+h)%(2*h)-h)::decode h t.length ((a+2*h*zeval (2*h) t+h)/(2*h))=a::t
  rw[show a+2*h*zeval (2*h) t+h=(a+h)+2*h*zeval (2*h) t by ring,
      Int.add_mul_emod_self_left,Int.emod_eq_of_lt lo hi,Int.add_mul_ediv_left _ _ bp,Int.ediv_eq_zero_of_lt lo hi]
  simp only[add_sub_cancel_right,zero_add];rw[ih (by omega)]
theorem length_add(p q:ZWord):(add p q).length=max p.length q.length:=by
 induction p generalizing q with
 | nil=>simp[add]
 | cons a t ih=>cases q with
  | nil=>simp[add]
  | cons b r=>simp only[add,List.length_cons,ih];omega
lemma length_lin(a b:ℤ)(p:ZWord):(lin a b p).length=p.length+1:=by
 simp only[lin,length_add,scale,List.length_map,List.length_cons];omega
theorem length_aff(a k:ℤ)(p:ZWord):(aff a k p).2.length=p.length:=by
 induction p with
 | nil=>rfl
 | cons c t ih=>simp only[aff,length_add,length_lin,ih,List.length_cons,List.length_nil];omega
def fastShift (h a k:ℤ)(p:ZWord):ZWord:=decode h p.length (point (a+2*h) k p).2
theorem fastShift_eq{h a k C:ℤ}(p:ZWord)(kp:0≤k)(kl:k≤C)(ac:|a|+1≤C)(bd:C^p.length*size p<h):
 fastShift h a k p=(aff a k p).2:=by
 unfold fastShift
 rw[←afZ a k (2*h),←length_aff a k p]
 exact decode_correct _ _ ((aff_bound kp kl ac p).trans_lt bd)
#print axioms fastShift_eq
end SphericalDesigns.Mask
