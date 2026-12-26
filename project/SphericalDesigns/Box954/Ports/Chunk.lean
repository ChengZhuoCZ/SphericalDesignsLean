import SphericalDesigns.Box954.Ports.Witness
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 450000
def slice (f:Nat→Int)(s n:Nat):Int:=((List.range n).map (fun j=>f (s+j))).sum
theorem slice_step (f:Nat→Int)(s n:Nat):slice f s (n+1)=f s+slice f (s+1) n:=by
 unfold slice
 rw[List.range_succ_eq_map]
 simp only[List.map_cons,List.sum_cons,List.map_map,Nat.add_zero]
 congr 1
 apply congrArg List.sum
 apply List.map_congr_left
 intro j _
 change f (s+(j+1))=f (s+1+j)
 rw[show s+(j+1)=s+1+j by omega]
theorem slice_add (f:Nat→Int)(s a b:Nat):slice f s (a+b)=slice f s a+slice f (s+a) b:=by
 induction a generalizing s with
 | zero=>simp[slice]
 | succ a ih=>
   rw[show a+1+b=(a+b)+1 by omega,slice_step,ih,slice_step,Int.add_assoc]
   rw[show s+1+a=s+(a+1) by omega]
theorem slice_merge {f:Nat→Int}{s a b:Nat}{v w:Int}
 (left:slice f s a=v)(right:slice f (s+a) b=w):slice f s (a+b)=v+w:=by rw[slice_add,left,right]
def capTerm (u n i:Nat):Int:=let k:Int:=(i:Int)-125
 absI (kfun 1 n k)*rawCap n (dest u-k)
theorem cap_source (u n:Nat):cropped 1 (dest u) n=slice (capTerm u n) 0 250:=by
 simp only[cropped,capTerm,slice,Nat.zero_add]
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
