import SphericalDesigns.BoxCenter954.Polynomial
import SphericalDesigns.BoxCenter954.SourceRows
import SphericalDesigns.BoxCenter954.Labels
import SphericalDesigns.Mass954.Paired
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
open Real Complex Finset Polynomial Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full ExactWordConvolution
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536
theorem raw_tags:∀(p:Fin 505)(c:Bool)(h:Fin 3),
 signRaw (given (g:=middle 4) c p)*refRaw h (given c p)=extData h.val (ix c) p.val:=raw_labels_from_words sour_dict mass_dict
def inputPick(h:Fin 3)(c:Bool)(l t:ℕ):ℤ:=if t ≤ l  ∧  l-t<505 then extData h.val (ix c) (l-t) else 0
lemma lifted(h:Fin 3)(j:Fin 504)(i:ℕ)(hi:i<250)(c:Bool):
 liftInput (j.val:ℤ) (refVec h) c ((i:ℤ)-125)=(inputPick h c (j.val+125) i:ℂ)/10^12:=by
 have zl:-(125:ℤ)<(j.val:ℤ)-((i:ℤ)-125):=by omega
 have zh:(j.val:ℤ)-((i:ℤ)-125)<1009:=by omega
 by_cases e:i ≤ j.val+125  ∧  j.val+125-i<505
 · have m:((j.val:ℤ)-((i:ℤ)-125))%1009=(j.val:ℤ)-((i:ℤ)-125):=Int.emod_eq_of_lt (by omega) zh
   have u:((j.val:ℤ)-((i:ℤ)-125)).toNat=j.val+125-i:=by omega
   unfold liftInput lookupN;rw[m,u];simp only[show j.val+125-i<middle 4+250 by rw[g_id];omega,↓reduceDIte]
   rw[ref_real,sign_real,inputPick,if_pos e]
   have a:=raw_tags ⟨j.val+125-i,e.2⟩ c h
   change _=(extData h.val (ix c) (j.val+125-i):ℂ)/_
   rw[←a];push_cast;ring
 · let z:ℤ:=(j.val:ℤ)-((i:ℤ)-125)
   have ou:¬(z%1009).toNat<middle 4+250:=by
    rw[g_id]
    by_cases neg:z<0
    · have pos:0≤z+1009:=by change 0≤(j.val:ℤ)-((i:ℤ)-125)+1009;omega
      have top:z+1009<1009:=by omega
      have id:z%1009=z+1009:=by rw[←Int.add_emod_right z 1009,Int.emod_eq_of_lt pos top]
      rw[id];dsimp[z];omega
    · have id:=Int.emod_eq_of_lt (le_of_not_gt neg) zh
      change ¬(z%1009).toNat<255+250
      rw[show z%1009=z from id];dsimp[z];omega
   unfold liftInput lookupN inputPick
   rw[dif_neg ou,if_neg e];push_cast;rw[zero_div]
lemma sum_range_kernel (f:ℤ→ℂ):
 (∑k∈retained 125,f k)=∑i∈range 250,f ((i:ℤ)-125):=by
 unfold retained;rw[Int.Ico_eq_finset_map,sum_map]
 apply sum_congr (by decide +kernel);intro i _;congr 1
lemma channel(h:Fin 3)(r c:Bool)(j:Fin 504):
 finiteAct r c (liftInput j (refVec h) c)=
 (((vec 505 (cdata (catK ⟨ix r,by cases r <;> decide⟩ c).val)*
    vec 505 (extData h.val (ix c))).coeff (j.val+125):ℤ):ℂ)/(2^48*10^12):=by
 let v:=catK (⟨ix r,by cases r <;> decide⟩:Fin 2) c
 have tag:(if r=c then 0 else ix r+1)=v.val:=by cases r <;>cases c <;>rfl
 have sub:(range 250)⊆range 505:=range_mono (by decide)
 have extra:(∑ i∈range 250,cdata v.val i*inputPick h c (j.val+125) i)=
  ∑i∈range 505,cdata v.val i*inputPick h c (j.val+125) i:=by
   apply sum_subset sub;intro l _ hy;have lb:¬l<250:=fun w=>hy (mem_range.mpr w);simp[cdata,lb]
 rw[finiteAct,sum_range_kernel,product_coeff]
 change _= (((∑i∈range 505,cdata v.val i*inputPick h c (j.val+125) i):ℤ):ℂ)/_
 rw[←extra];push_cast;rw[sum_div];apply sum_congr rfl
 intro i hi
 have it:=mem_range.mp hi
 have dc:=linear_dict ⟨i,it⟩ r c
 rw[tag] at dc
 unfold core;rw[lifted h j i it c,show (((i:ℤ)-125)+125).toNat=i by omega,←dc]
 ring
theorem physical_product(h:Fin 3)(r:Bool)(j:Fin 504):
 wholeBody r j (refVec h)=(convAt h.val (ix r) j.val:ℂ)/(2^48*10^12):=by
 rw[wholeBody,channel,channel,←add_div,←Int.cast_add]
 let c:Fin 2:=⟨ix r,by cases r <;>decide⟩
 have p:=congrArg (fun P:Polynomial ℤ=>P.coeff (j.val+125)) (all_coef h c)
 simp only[productPoly,coeff_add,coeff_vec,if_pos (show j.val+125<1010 by omega)] at p
 change ((_:ℤ):ℂ)/_ = _
 rw[←extract] at p
 simpa only[convAt,c,ix,Bool.cond_true,Bool.cond_false,Fin.val_mk] using
   congrArg (fun a:ℤ=>(a:ℂ)/(2^48*10^12)) p
#print axioms physical_product
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
