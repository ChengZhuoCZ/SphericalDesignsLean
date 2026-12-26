import SphericalDesigns.Joint954.Leaf00
import SphericalDesigns.Joint954.Leaf01
import SphericalDesigns.Joint954.Leaf02
import SphericalDesigns.Joint954.Leaf03
import SphericalDesigns.Joint954.Leaf04
import SphericalDesigns.Joint954.Leaf05
import SphericalDesigns.Joint954.Leaf06
import SphericalDesigns.Joint954.Leaf07
import SphericalDesigns.Joint954.Leaf08
import SphericalDesigns.Joint954.Leaf09
import SphericalDesigns.Joint954.Leaf10
import SphericalDesigns.Joint954.Leaf11
import SphericalDesigns.Joint954.Leaf12
import SphericalDesigns.Joint954.Leaf13
import SphericalDesigns.Joint954.Leaf14
import SphericalDesigns.Joint954.Leaf15
import SphericalDesigns.Joint954.Leaf16
import SphericalDesigns.Joint954.Leaf17
import SphericalDesigns.Joint954.Leaf18
import SphericalDesigns.Joint954.Leaf19
import SphericalDesigns.Joint954.Leaf20
import SphericalDesigns.Joint954.Leaf21
import SphericalDesigns.Joint954.Leaf22
import SphericalDesigns.Joint954.Leaf23
import SphericalDesigns.Joint954.Leaf24
import SphericalDesigns.Box954.JointAccess
import SphericalDesigns.SourceSolve954.ActualTermAction
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
open Real Complex Finset Kernel.Characteristic Direct954 Joint954 SourceSolve Wide.Terms954
noncomputable section
set_option maxHeartbeats 4500000
set_option maxRecDepth 65536
/-- The retained lattice is half-open: j=0 represents k=-125 and j=249
represents k=124. The extra tabulation k=125 is NOT a retained slot. -/
theorem actual_7500(j:Fin 250)(s:Bool)(n:Fin 15):
 aggregate (⟨j.val,by omega⟩:Fin 251) s n=(cf s n.val j.val,0):=by
 have hj:j.val/10≤24:=by omega
 generalize eq:j.val/10=q at hj
 interval_cases q
 · have ev:=leaf0 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 0+j.val%10=j.val by omega] using ev
 · have ev:=leaf1 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 10+j.val%10=j.val by omega] using ev
 · have ev:=leaf2 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 20+j.val%10=j.val by omega] using ev
 · have ev:=leaf3 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 30+j.val%10=j.val by omega] using ev
 · have ev:=leaf4 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 40+j.val%10=j.val by omega] using ev
 · have ev:=leaf5 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 50+j.val%10=j.val by omega] using ev
 · have ev:=leaf6 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 60+j.val%10=j.val by omega] using ev
 · have ev:=leaf7 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 70+j.val%10=j.val by omega] using ev
 · have ev:=leaf8 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 80+j.val%10=j.val by omega] using ev
 · have ev:=leaf9 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 90+j.val%10=j.val by omega] using ev
 · have ev:=leaf10 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 100+j.val%10=j.val by omega] using ev
 · have ev:=leaf11 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 110+j.val%10=j.val by omega] using ev
 · have ev:=leaf12 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 120+j.val%10=j.val by omega] using ev
 · have ev:=leaf13 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 130+j.val%10=j.val by omega] using ev
 · have ev:=leaf14 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 140+j.val%10=j.val by omega] using ev
 · have ev:=leaf15 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 150+j.val%10=j.val by omega] using ev
 · have ev:=leaf16 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 160+j.val%10=j.val by omega] using ev
 · have ev:=leaf17 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 170+j.val%10=j.val by omega] using ev
 · have ev:=leaf18 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 180+j.val%10=j.val by omega] using ev
 · have ev:=leaf19 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 190+j.val%10=j.val by omega] using ev
 · have ev:=leaf20 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 200+j.val%10=j.val by omega] using ev
 · have ev:=leaf21 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 210+j.val%10=j.val by omega] using ev
 · have ev:=leaf22 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 220+j.val%10=j.val by omega] using ev
 · have ev:=leaf23 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 230+j.val%10=j.val by omega] using ev
 · have ev:=leaf24 ⟨j.val%10,by omega⟩ s n
   change aggregate _ s n=_
   unfold aggregate;dsimp only
   rw[eq]
   simpa only[show 240+j.val%10=j.val by omega] using ev
theorem physical_kernel_word (c:Bool)(n:Fin 15)(i:Fin 250):
 tabTerm c n ((i.val:ℤ)-125)=(kfun (classIx c) n.val ((i.val:ℤ)-125):ℂ)/10^12:=by
 have in1:(((i.val:ℤ)-125+125).toNat)=i.val:=by omega
 have in2:-125≤((i.val:ℤ)-125) ∧ (i.val:ℤ)-125<125:=by omega
 rw[tabTerm,dif_pos (by omega),same_k,extterm,if_pos in2]
 simp only[in1]
 rw[actual_7500 i c n]
 have eq (z:ℤ):(z:ℂ)/10^12=(((z:ℝ)/10^12:ℝ):ℂ):=by push_cast;rfl
 rw[eq];apply Complex.ext <;>simp only[Wide.number, Complex.ofReal_re,Complex.ofReal_im,Int.cast_zero,zero_div]
#print axioms actual_7500
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
