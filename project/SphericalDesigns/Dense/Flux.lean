import SphericalDesigns.Dense.Waves

/-! Decode the polynomial residual, including the mirror edge at
the left boundary and the zero edge at the right. -/
namespace SphericalDesigns.Dense.Difference
open VerifiedDot Finset
noncomputable section
set_option maxHeartbeats 2200000
set_option maxRecDepth 8192

def edge (d p : ℕ) (f : Column) (i : ℕ) : ℤ :=
  ((d:ℤ)+p+i)*(((d-1:ℕ):ℤ)-i)*(f i-f (i+1))
def prevEdge (d p : ℕ) (f : Column) (i : ℕ) : ℤ :=
  if i=0 then ((d-1+p:ℕ):ℤ)*d*((if p=0 then f 1 else -f 0)-f 0)
  else edge d p f (i-1)
def defect (d p s : ℕ) (f : Column) (i : ℕ) :=
  edge d p f i - prevEdge d p f i - (s:ℤ)*(s+1)*f i

variable {d p j s i : ℕ} {z : ℤ} {f : Column}

lemma increment (d : ℕ) (z : ℤ) (i : ℕ) :
    |field d 83 z i-field d 83 z (i+1)| ≤ 2^86 :=
  (zsub_le (field_bound ..) (field_bound ..)).trans (by norm_num)

lemma flux_eq (a : 2 ≤ d) (v : d ≤ 512) (w : Code d 83 z) (p : ℕ) :
    flux d p z = zword 256 (d-1) (edge d p (field d 83 z)) := by
  have n : d-1 ≤ 2^9 := by omega
  have b (i : ℕ) (h : i < d-1) :
      |((d-1:ℕ):ℤ)*(field d 83 z i-field d 83 z (i+1)) -
         (i:ℤ)*(field d 83 z i-field d 83 z (i+1))| ≤ 2^98 := by
    rw [←sub_mul]
    exact (zmul_le (show |((d-1:ℕ):ℤ)-i| ≤ 512 by rw [abs_le];omega)
      (increment d z i)).trans (by norm_num)
  simp only [flux,w.head (by decide),w.tail (by decide) (by omega),zsub]
  rw [index_eq (by decide : 86+2 ≤ 256) n (fun i _ => increment d z i),
    zsmul,zsub,index_eq (by decide : 98+2 ≤ 256) n b,zsmul,zadd]
  apply zcongr;intro i _
  unfold edge;ring

lemma full_edge (a : 2 ≤ d) (v : d ≤ 512) (w : Code d 83 z) (p : ℕ) :
    flux d p z = zword 256 d (edge d p (field d 83 z)) := by
  rw [flux_eq a v w]
  generalize field d 83 z = f
  cases d with
  | zero => omega
  | succ d =>
    simp only [Nat.succ_sub_one,zword,sum_range_succ,edge,sub_self,mul_zero,zero_mul,add_zero]

lemma full_prev (a : 2 ≤ d) (v : d ≤ 512) (w : Code d 83 z) (p : ℕ) :
    2^256 * flux d p z + wall d p z =
      zword 256 d (prevEdge d p (field d 83 z)) := by
  rw [flux_eq a v w,wall]
  simp only [w.first (by decide) (by omega),w.at_one (by decide) (by omega : 1<d)]
  generalize field d 83 z = f
  cases d with
  | zero => omega
  | succ d =>
    rw [zhead]
    simp only [prevEdge,if_true,Nat.succ_ne_zero,if_false,Nat.succ_sub_one]

lemma edge_bound (v : d ≤ 512) (k : p ≤ 1) (t : i < d) (z : ℤ) :
    |edge d p (field d 83 z) i| ≤ 2^107 := by
  exact (zmul_le (zmul_le (show |(d:ℤ)+p+i| ≤ 1024 by rw [abs_le];omega)
    (show |((d-1:ℕ):ℤ)-i| ≤ 512 by rw [abs_le];omega)) (increment d z i)).trans (by norm_num)

lemma prev_bound (v : d ≤ 512) (k : p ≤ 1) (t : i < d) (z : ℤ) :
    |prevEdge d p (field d 83 z) i| ≤ 2^107 := by
  unfold prevEdge
  split
  · have l : |if p=0 then field d 83 z 1 else -field d 83 z 0| ≤ 2^83 := by
      split
      · exact field_bound ..
      · rw [abs_neg];exact field_bound ..
    exact (zmul_le (zmul_le (show |((d-1+p:ℕ):ℤ)| ≤ 1024 by rw [abs_le];omega)
      (show |(d:ℤ)| ≤ 512 by rw [abs_le];omega))
      (zsub_le l (field_bound d 83 z 0))).trans (by norm_num)
  · exact edge_bound v k (by omega : i-1 < d) z

lemma read_poly (a : 2 ≤ d) (v : d ≤ 512) (k : p ≤ 1) (r : 2*j+p ≤ 999)
    (w : Code d 83 z) (u : polyOk d p j z = true) (m : i < d) :
    |defect d p (2*j+p) (field d 83 z) i| ≤ 2^22 := by
  simp only [polyOk] at u
  have h : 2*(j:ℤ)+p = ((2*j+p:ℕ):ℤ) := by push_cast;rfl
  rw [h,full_prev a v w,full_edge a v w,zsub] at u
  have y : ((2*j+p:ℕ):ℤ)*(((2*j+p:ℕ):ℤ)+1)*z =
      zword 256 d (fun i => ((2*j+p:ℕ):ℤ)*(((2*j+p:ℕ):ℤ)+1)*field d 83 z i) := by
    conv_lhs => rw [w.eq (by decide)]
    rw [zsmul]
  rw [y,zsub] at u
  have b : |((2*j+p:ℕ):ℤ)| ≤ 1024 := by rw [abs_le];omega
  have c : |((2*j+p:ℕ):ℤ)+1| ≤ 1024 := by rw [abs_le];omega
  exact Code.bound (by decide : 22 < 256) (fun n t => (add_le_add
    (zsub_le (zsub_le (edge_bound v k t z) (prev_bound v k t z))
      (zmul_le (zmul_le b c) (field_bound d 83 z n))) le_rfl).trans_lt (by norm_num)) u m

end
end SphericalDesigns.Dense.Difference
