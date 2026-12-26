import SphericalDesigns.Box954.MapFar
import SphericalDesigns.Box954.Guard.Type
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Finset Real Complex Kernel Kernel.PoleNormalization Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full
noncomputable section
set_option maxHeartbeats 1300000
set_option maxRecDepth 65536
lemma loc_real(s:Bool)(d:Fin 58):(loc s d).val=(if s then 503-d.val else d.val):=by cases s <;>rfl
lemma loc_int(s:Bool)(d:Fin 58):((loc s d).val:ℤ)=realSlot s d.val:=by
 cases s <;>simp only[loc_real,realSlot,Bool.false_eq_true,↓reduceIte,Nat.cast_sub (show d.val≤503 by omega),Nat.cast_ofNat]
lemma directionY(s:Bool):direction s false=1:=by cases s <;>rfl
lemma loc_end(s:Bool)(d:Fin 58):(distIx (loc s d)).val=d.val:=by
 change Fast.lev _=_;unfold Fast.lev;rw[loc_real];cases s <;>simp only[Bool.false_eq_true,↓reduceIte] <;>omega
lemma side_loc(s:Bool)(d:Fin 58):decide (252≤(loc s d).val)=s:=by
 cases s <;>simp only[loc,Fin.val_mk,Bool.false_eq_true,↓reduceIte] <;>simp <;>omega
namespace AtSite
variable(P:(j:Fin 504)→AtSite j)(D:FixedData)
def signedBase(s:Bool)(r:Fin 116):ℝ:=oneSide s (myD r) (FixBase D) (decide (r.val<58))-
 (muQ r.val:ℝ)*oneSide s 0 (FixBase D) false
lemma baseline_center(s:Bool)(r:Fin 116):
 |signedBase D s r-(nearBaseQ r.val s:ℝ)|≤(1+|(muQ r.val:ℝ)|)*(eB:ℝ):=by
 let c:=decide (r.val<58);let d:=myD r
 have H:|oneSide s d (FixBase D) c-direction s c*(bas (rowC r.val) (loc s d).val:ℝ)|≤(eB:ℝ):=by
  unfold oneSide;rw[←mul_sub,abs_mul,direction_abs,one_mul,←same_class]
  exact D.base c _
 have G:|oneSide s 0 (FixBase D) false-(bas 1 (loc s 0).val:ℝ)|≤(eB:ℝ):=by
  unfold oneSide;rw[directionY,one_mul];exact D.base false _
 have z:=signed_close (μ:=(muQ r.val:ℝ)) H G
 unfold signedBase nearBaseQ;dsimp only;push_cast
 rw[loc_real,loc_real] at z
 have ss:(((if s && rowC r.val==0 then -1 else 1):ℚ):ℝ)=direction s c:=by
  cases s <;>by_cases v:r.val<58 <;>simp[c,direction,rowC,v,poleSign]
 rw[ss]
 simpa only[d,myD,Fin.val_mk,Nat.sub_zero] using z
lemma signed_decomposition(s:Bool)(r:Fin 116)(u:Node→ℝ):
 let c:=decide (r.val<58)
 let d:=myD r
 let μ:ℝ:=muQ r.val
 oneSide s d (physicalOut P D u) c-μ*polarValue P s =
 signedBase D s r+(orientedField P s c d.val u-μ*orientedField P s false 0 u)+
 deltaPulse s (samePulse s D.nullSol) r*alpha P D s u+
 deltaPulse s (otherPulse s D.nullSol) r*alpha P D (!s) u:=by
 dsimp only
 rw[←actual_poles P D u s]
 unfold physicalOut oneSide signedBase prep orientedField deltaPulse otherPulse samePulse
 simp only[loc_int,directionY,one_mul]
 cases s <;>simp only[oneSide,Bool.false_eq_true,↓reduceIte,Bool.not_true,Bool.not_false,direction,poleSign,one_mul,Fin.val_zero,Nat.cast_zero] <;>ring
/-- Every genuinely free near coordinate is strictly interior.  The two
non-free Y positions are shown separately to be the exact trial values. -/
theorem physical_near(r:Fin 116)(s:Bool)(u:Node→ℝ)(sol:trueOperator 4 u=exteriorNL P)
 (located:∃a:FastDual.RawRow,GuardTable.Safe r.val a) (big:‖exteriorNL P‖≤(ext:ℝ)) (bp:∀s,‖actualNL P false (PortCheck.slotY s)‖<385/1000+(ep:ℝ))
 (sm:‖u‖≤295/100*(ext:ℝ))(total:(∑j:Fin 504,(P j).E)≤(85/1000:ℝ)^2):
 let c:=decide (r.val<58)
 let j:=loc s (myD r)
 let x:=coordOut P D u c j
 (r.val=58 ∧ x=0 ∧ physicalOut P D u false j=polarValue P s) ∨
 (((rangeNearQ r.val).1:ℝ)<x ∧ x<((rangeNearQ r.val).2:ℝ)):=by
 dsimp only
 by_cases zero:r.val=58
 · left
   have h:myD r=0:=Fin.ext (by change r.val%58=0;rw[zero])
   rw[h];refine ⟨zero,?_,actual_poles P D u s⟩
   simp only[coordOut,zero,loc_end,Fin.val_zero,Nat.not_lt.mpr le_rfl,decide_false, Bool.not_false,
    decide_true,Bool.and_self,↓reduceIte]
 let c:=decide (r.val<58);let μ:ℝ:=muQ r.val;let d:=myD r
 let j:=loc s d;let x:=coordOut P D u c j;let tg:=polarValue P s
 have free:(!c && decide ((distIx j).val=0))=false:=by
  dsimp[j,d,c];rw[loc_end];unfold myD rowD;simp;omega
 have actual:x=oneSide s d (physicalOut P D u) c:=by
  change (if !c && decide ((distIx j).val=0) then _ else _)=_
  rw[free,if_neg (by decide)];unfold j;rw[side_loc];rfl
 obtain ⟨a,good,guard⟩:=located
 let z:=closeLow (classIx c) (rowD r.val) muls[r.val]! a.z s
 have g:NearPartial.guardedWith r.val z s=true:=by simpa only[z,c,same_class,rowC] using guard s
 have intervals:=stencil_interval P r a good s total
 have N:=input_readout P r a good s g u sol big sm total
 have B:=baseline_center D s r
 have H:=joint_pulse_enclosure s D.nullSol r D.pulse (alpha P D s u) (alpha P D (!s) u)
    (actual_amplitudes P D u bp sm s) (actual_amplitudes P D u bp sm (!s))
 have poly:=signed_decomposition P D s r u
 dsimp only at poly
 rw[←actual] at poly
 let n:=orientedField P s c d.val u-μ*orientedField P s false 0 u
 let b:=signedBase D s r
 let t:=readStencil P r a s
 let h:=deltaPulse s (samePulse s D.nullSol) r*alpha P D s u+deltaPulse s (otherPulse s D.nullSol) r*alpha P D (!s) u
 change |n-t|≤_ at N;change |b-(nearBaseQ r.val s:ℝ)|≤_ at B;change |h|≤_ at H
 have out:x-μ*tg=b+n+h:=by rw[poly];dsimp[h];ring
 have lim:((guardBudget r.val z):ℝ)=1/10^5+(outerErrorQ r.val:ℝ)+(z.mot:ℝ)/(rowScale:ℝ)+
   (1+|μ|)*(eB:ℝ)+(anchorBudgetQ r.val:ℝ):=by
  unfold guardBudget;push_cast;rw[re_qabs]
 change (z.lo:ℝ)/(rowScale:ℝ)-(z.mot:ℝ)/(rowScale:ℝ)≤t ∧ t≤(z.hi:ℝ)/(rowScale:ℝ)+(z.mot:ℝ)/(rowScale:ℝ) at intervals
 have accepted:=accepted_guard (x:=x) (port:=tg) g (fun w=>(zero w).elim)
   (by rw[out,lim];linarith only[(abs_le.mp N).1,(abs_le.mp B).1,(abs_le.mp H).1,intervals.1])
   (by rw[out,lim];linarith only[(abs_le.mp N).2,(abs_le.mp B).2,(abs_le.mp H).2,intervals.2])
   (port_shape P s).2
 exact Or.inr (accepted.resolve_left (fun k=>zero k.1))
#print axioms physical_near
end AtSite
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
