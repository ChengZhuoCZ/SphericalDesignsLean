import SphericalDesigns.LatitudeNonlinearPolynomial
import SphericalDesigns.LatitudeMomentPhysical
import SphericalDesigns.TransitionBoxes
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.Joint
open SphereCert.Support Kernel.Characteristic Transition.Geom
noncomputable section
set_option maxHeartbeats 850000
def Q:ℕ:=10^13
private theorem qp : 0<(Q:ℤ):=by decide
def plus(a b:ZBox):ZBox:=⟨a.lo+b.lo,a.hi+b.hi⟩
lemma hplus{a b:ZBox}{x y:ℝ}(h:a.Holds Q x)(g:b.Holds Q y):(plus a b).Holds Q (x+y):=by
 rcases h with ⟨u,v⟩;rcases g with ⟨l,k⟩
 unfold plus ZBox.Holds;push_cast;rw[mul_add];exact ⟨add_le_add u l,add_le_add v k⟩
def times(m:ℕ)(a:ZBox):ZBox:=⟨m*a.lo,m*a.hi⟩
lemma htimes(m:ℕ){a:ZBox}{x:ℝ}(h:a.Holds Q x):(times m a).Holds Q (m*x):=by
 unfold times ZBox.Holds;push_cast;rw[mul_left_comm];exact ⟨mul_le_mul_of_nonneg_left h.1 (Nat.cast_nonneg _),mul_le_mul_of_nonneg_left h.2 (Nat.cast_nonneg _)⟩
def powR(a:ZBox):ℕ→ZBox
| 0 =>ratCell Q 1
| n+1 =>mulOut Q (powR a n) a
lemma hpow{a:ZBox}{x:ℝ}(h:a.Holds Q x)(n:ℕ):(powR a n).Holds Q (x^n):=by
 induction n with
 |zero=>simpa[powR] using ratCell_sound Q 1
 |succ n ih=>simpa only[powR,pow_succ] using mulOut_sound qp ih h
def mon(z v:ZBox)(p:Term):ZBox:=
 mulOut Q (mulOut Q (ratCell Q p.1) (powR z p.2.1)) (powR v p.2.2)
def poly(z v:ZBox)(p:List Term):ZBox:=
 p.foldr (fun t a=>plus (mon z v t) a) (ratCell Q 0)
lemma poly_sound{z v:ZBox}{x y:ℝ}(hz:z.Holds Q x)(hv:v.Holds Q y)(p:List Term):
 (poly z v p).Holds Q ((p.map (value x y)).sum):=by
 induction p with
 |nil=>simpa[poly] using ratCell_sound Q 0
 |cons t p ih=>
  exact hplus (mulOut_sound qp (mulOut_sound qp (ratCell_sound Q t.1) (hpow hz _)) (hpow hv _)) ih
def raw(zl zu:ℤ):ZBox:=divPos ⟨(Q:ℤ)*zl,(Q:ℤ)*zu⟩ (10^6)
lemma hraw{zl zu:ℤ}{x:ℝ}(h1:(zl:ℝ)≤10^6*x)(h2:10^6*x≤(zu:ℝ)):(raw zl zu).Holds Q x:=by
 have h:(⟨(Q:ℤ)*zl,(Q:ℤ)*zu⟩:ZBox).Holds Q (10^6*x):=by
  unfold ZBox.Holds;dsimp only;push_cast;exact ⟨mul_le_mul_of_nonneg_left h1 (by positivity),mul_le_mul_of_nonneg_left h2 (by positivity)⟩
 have o:=divPos_sound (d:=(10^6:ℤ)) (by decide) h
 convert o using 1 <;> norm_num [raw]
def zcell(r:Raw)(m:ℕ):ZBox:=divPos (raw r.xl r.xu) m
def vcell(r:Raw)(m d:ℕ):ZBox:=
 if d=0 then divPos (plus (powR (zcell r m) 2) (ratCell Q (-(1/4)))) 2 else divPos (raw r.yl r.yu) m
def sourceCell(r:Raw)(m d n:ℕ):ZBox:=times m (poly (zcell r m) (vcell r m d) (terms n))
theorem source_sound(r:Raw){m d n:ℕ}{X Y s:ℝ}(hm:0<m)(hin:r.represented X Y)
 (hl:3≤n)(hu:n≤15)(hs:s^2=1/4+2*(if d=0 then ((X/m)^2-1/4)/2 else Y/m)-(X/m)^2):
 (sourceCell r m d n).Holds Q (m*(rawMoment n (X/m) s-originLinear n (X/m)
   (if d=0 then ((X/m)^2-1/4)/2 else Y/m))):=by
 obtain ⟨xa,xb,ya,yb⟩:=hin
 have mp:(0:ℤ)<m:=by exact_mod_cast hm
 have hz:(zcell r m).Holds Q (X/m):=by simpa[zcell] using divPos_sound mp (hraw xa xb)
 have hv:(vcell r m d).Holds Q (if d=0 then ((X/m)^2-1/4)/2 else Y/m):=by
  unfold vcell;by_cases d0:d=0
  · rw[if_pos d0,if_pos d0];have z:=hplus (hpow hz 2) (ratCell_sound Q (-(1/4):ℚ))
    simpa only[Rat.cast_neg,Rat.cast_div,Rat.cast_one,Rat.cast_ofNat,Int.cast_ofNat,sub_eq_add_neg]
      using divPos_sound (d:=2) (by decide) z
  · rw[if_neg d0,if_neg d0];simpa using divPos_sound mp (hraw ya yb)
 rw[nonlinear_coefficients hl hu _ _ _ hs,add_sub_cancel_left]
 exact htimes m (poly_sound hz hv _)
#print axioms source_sound
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.Joint
