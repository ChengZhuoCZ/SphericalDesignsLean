import SphericalDesigns.LatitudePackedFFT
namespace SphericalDesigns.Construction.BoxFFT.Packed
open Real Complex SphereCert.Support
noncomputable section
set_option maxHeartbeats 500000
lemma real_precision (a:ℤ){x:ℝ}(h:(divPos (rect a (rad 10)) 1024).Holds B x):
 |x-(a:ℝ)/(1024*10^12)|<93/10^12:=by
 let l:ℤ:= (a*100000000-9447840000000)/1024
 let u:ℤ:= -((-(a*100000000+9447840000000))/1024)
 have hl:(l:ℝ)≤100000000000000000000*x ∧ 100000000000000000000*x≤(u:ℝ):=by
  simpa only[l,u,divPos,rect,rad,ceilDiv,B,precision,ZBox.Holds,show (10:ℕ)≠0 by decide,ite_false,
    Nat.reduceSub,Int.reducePow,Int.reduceMul,Nat.reducePow,Int.cast_natCast,Nat.cast_ofNat] using h
 have el:a*100000000-9447840000000-1023≤1024*l:=by dsimp[l];omega
 have eu:1024*u≤a*100000000+9447840000000+1023:=by dsimp[u];omega
 have pl:(a:ℝ)*100000000-9447840000000-1023≤1024*(l:ℝ):=by exact_mod_cast el
 have pu:1024*(u:ℝ)≤(a:ℝ)*100000000+9447840000000+1023:=by exact_mod_cast eu
 apply abs_lt.mpr
 constructor <;> linarith only[hl.1,hl.2,pl,pu]
def approx (w:Array ℕ)(j:ℕ):ℂ:=let p:=word w j
  ⟨(p.1:ℝ)/(1024*10^12),(p.2:ℝ)/(1024*10^12)⟩
theorem normalized_error (w:Array ℕ)(j:ℕ)(v:ℂ)(h:Holds B (normOut (cell w 10 j) 1024) v):
 ‖v-approx w j‖<186/10^12:=by
 have a:=real_precision _ h.1
 have b:=real_precision _ h.2
 apply lt_of_le_of_lt (Complex.norm_le_abs_re_add_abs_im _)
 simp only[Complex.sub_re,Complex.sub_im,approx]
 linarith only[a,b]
end
end SphericalDesigns.Construction.BoxFFT.Packed
