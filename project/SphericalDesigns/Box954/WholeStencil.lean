import SphericalDesigns.Box954.SharedPacket
import SphericalDesigns.Box954.AnchorJoint
import SphericalDesigns.Box954.CoupledPhysicalNear
import SphericalDesigns.Box954.PhysicalProjection
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel.Characteristic.Direct954 Joint954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1750000
set_option maxRecDepth 65536
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)
def Vpacket (s c:Bool)(d:ℤ)(m:ℕ):ℝ:=packet c d (fun (i:Fin m)(n:Fin 15)=>sharedForce P s i.val n.val)
lemma window_real(s c:Bool)(d:ℤ)(m:ℕ):
 (windowPacket P s c d m).re=Vpacket P s c d m/(dex*srcs:ℝ):=by
 have h:windowPacket P s c d m=((Vpacket P s c d m/(dex*srcs:ℝ):ℝ):ℂ):=by
  unfold windowPacket Vpacket sharedForce;push_cast;rfl
 rw[h,Complex.ofReal_re]
lemma applied_window(s:Bool)(m:ℕ)(W:AWitness):
 rowCL (wr W) (sampleWindow P s m)=
 (∑j∈range 250,(W.w j:ℝ)*Vpacket P s (sel j) (-1-(j%125:ℕ)) m)/(dex*dex*srcs:ℝ):=by
 rw[rowCL_eval,←Fin.sum_univ_eq_sum_range (fun j:ℕ=>(W.w j:ℝ)*Vpacket P s (sel j) (-1-(j%125:ℕ)) m),sum_div]
 apply sum_congr rfl;intro j _
 change (W.w j.val:ℝ)/10^12*(windowPacket P s (sel j.val) (frontBin j) m).re=_
 rw[window_real];unfold frontBin;norm_num only[dex,Int.cast_pow,Int.cast_ofNat];ring
def readStencil(r:Fin 116)(a:FastDual.RawRow)(s:Bool):ℝ:=
 let m:=rowD r.val+126
 let W:=FastDual.witness a.x a.y a.n a.s
 (windowPacket P s (decide (r.val<58)) (rowD r.val) m).re-(muQ r.val:ℝ)*(windowPacket P s false 0 m).re+
 rowCL (wr W) (sampleWindow P s m)
/-- Signed stencil including the separately applied nonlocal dual row. The same
real data and motion appear in the near source and its periodic continuation. -/
theorem stencil_interval(r:Fin 116)(a:FastDual.RawRow)(good:FastDual.Numeric r.val a)(s:Bool)
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 let z:=closeLow (classIx (decide (r.val<58))) (rowD r.val) muls[r.val]! a.z s
 (z.lo:ℝ)/(rowScale:ℝ)-(z.mot:ℝ)/(rowScale:ℝ)≤readStencil P r a s ∧
 readStencil P r a s≤(z.hi:ℝ)/(rowScale:ℝ)+(z.mot:ℝ)/(rowScale:ℝ):=by
 dsimp only
 let z:=closeLow (classIx (decide (r.val<58))) (rowD r.val) muls[r.val]! a.z s
 let R:ℝ:=rowScale
 have pos:0<R:=rowScale_pos
 have v:=coupled_physical_tail P r a good s total
 dsimp only at v
 let W:=FastDual.witness a.x a.y a.n a.s
 let V:ℝ:=(2^20*Vpacket P s (decide (r.val<58)) (rowD r.val) (rowD r.val+126)-
   (muls[r.val]!:ℝ)*Vpacket P s false 0 (rowD r.val+126))*10^12+
     2^20*∑j∈range 250,(W.w j:ℝ)*Vpacket P s (sel j) (-1-(j%125:ℕ)) (rowD r.val+126)
 change (z.lo:ℝ)-z.mot≤V ∧ V≤(z.hi:ℝ)+z.mot at v
 have eq:readStencil P r a s=V/R:=by
  dsimp only[readStencil,V,R];rw[window_real,window_real,applied_window]
  norm_num only[muQ,rowScale,mux,dex,srcs,Rat.cast_div,Rat.cast_mul,Rat.cast_pow,Rat.cast_intCast,Rat.cast_ofNat,
   Int.cast_pow,Int.cast_ofNat];dsimp only[W];ring
 change (z.lo:ℝ)/R-(z.mot:ℝ)/R≤_ ∧ _≤(z.hi:ℝ)/R+(z.mot:ℝ)/R
 rw[eq,←sub_div,←add_div];exact ⟨div_le_div_of_nonneg_right v.1 pos.le,div_le_div_of_nonneg_right v.2 pos.le⟩
def nonlinField(c:Bool)(j:ℤ)(u:Node→ℝ):ℝ:=(actualNL P c j).re+(body c j u).re
def orientedField(s c:Bool)(j:ℤ)(u:Node→ℝ):ℝ:=direction s c*nonlinField P c (realSlot s j) u
theorem input_readout(r:Fin 116)(a:FastDual.RawRow)(good:FastDual.Numeric r.val a)(s:Bool)
 {z side}(guard:NearPartial.guardedWith r.val z side=true)
 (u:Node→ℝ)(sol:trueOperator 4 u=exteriorNL P)(big:‖exteriorNL P‖≤(ext:ℝ))(small:‖u‖≤295/100*(ext:ℝ))
 (total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 |orientedField P s (decide (r.val<58)) (rowD r.val) u-
 (muQ r.val:ℝ)*orientedField P s false 0 u-readStencil P r a s|≤(outerErrorQ r.val:ℝ)+1/10^5:=by
 let c:=decide (r.val<58);let d:ℤ:=rowD r.val;let m:=rowD r.val+126;let μ:ℝ:=muQ r.val
 let W:=FastDual.witness a.x a.y a.n a.s
 let C:ℝ:=direction s c*(actualNL P c (realSlot s d)).re-(windowPacket P s c d m).re
 let D:ℝ:=direction s false*(actualNL P false (realSlot s 0)).re-(windowPacket P s false 0 m).re
 let E:ℝ:=(body c d (viewed s u)).re-μ*(body false 0 (viewed s u)).re-
  rowCL (wr W) (viewed s (exteriorNL P))
 let G:ℝ:=rowCL (wr W) (viewed s (exteriorNL P))-rowCL (wr W) (sampleWindow P s m)
 have cB:|C|≤(ep:ℝ):=by rw[show |C|=|(windowPacket P s c d m).re-direction s c*(actualNL P c (realSlot s d)).re| from abs_sub_comm ..];apply packet_eps P <;>first|exact total|dsimp[d,m,rowD];omega
 have dB:|D|≤(ep:ℝ):=by rw[show |D|=|(windowPacket P s false 0 m).re-direction s false*(actualNL P false (realSlot s 0)).re| from abs_sub_comm ..];apply packet_eps P <;>first|exact total|dsimp[m,rowD];omega
 have eB:|E|≤linNoise r.val+1/10^5:=true_physical_projection r a good guard _ _ (viewed_operator s u _ sol)
  ((viewed_same_norm ..).le.trans small) ((viewed_same_norm ..).le.trans big)
 have gB:|G|≤(wnum[r.val]!:ℝ)/10^12*(ep:ℝ):=signed_readout_error P r a good s total
 have ident:orientedField P s c d u-μ*orientedField P s false 0 u-readStencil P r a s=C-μ*D+E+G:=by
  dsimp only[orientedField,nonlinField,readStencil,C,D,E,G,W,d,m,c,μ]
  rw[physical_side,physical_side];ring
 change |orientedField P s c d u-μ*orientedField P s false 0 u-readStencil P r a s|≤_
 rw[ident]
 have bound:=abs_add_le (C-μ*D+E) G
 have v:=abs_add_le (C-μ*D) E
 have w:=abs_sub C (μ*D);rw[abs_mul] at w
 have q:=mul_le_mul_of_nonneg_left dB (abs_nonneg μ)
 have midpos:0≤((income (rowC r.val) (rowD r.val) muls[r.val]!:ℝ)/(ss*mux))* (ep:ℝ):=by
  have h:0≤(midQ r.val:ℝ):=by exact_mod_cast (valid_guard guard).1
  apply mul_nonneg _ (by norm_num [ep]);simpa only[midQ,Rat.cast_div,Rat.cast_mul,Rat.cast_intCast] using h
 unfold linNoise at eB
 unfold outerErrorQ;dsimp only
 simp only[Rat.cast_add,Rat.cast_mul,Rat.cast_div,Rat.cast_ofNat,Rat.cast_pow,Rat.cast_intCast,
  re_qabs, dex, Int.cast_pow,Int.cast_ofNat]
 dsimp only[μ] at w q
 linarith only[bound,v,w,q,cB,gB,eB,midpos]
#print axioms stencil_interval
#print axioms input_readout
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
