import SphericalDesigns.BoxCenter954.Dict.Core
import SphericalDesigns.Mass954.Paired
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
open Real Complex Finset Polynomial Kernel Kernel.Characteristic Kernel.Characteristic.Direct954 SourceSolve Full ExactWordConvolution
noncomputable section
set_option maxHeartbeats 1400000
set_option maxRecDepth 65536
def refVec(h:Fin 3):Node→ℝ:=if h.val=0 then proposal else northExtend (sol (if h.val=1 then Av else Pv))
def refRaw(h:Fin 3):Node→ℤ
 | .inl i=>(if h.val=0 then VN else if h.val=1 then Av else Pv)[i.val]!
 | .inr (.inl i)=>if h.val=0 then VS[i.val]! else 0
 | .inr (.inr i)=>if h.val=0 then inWord i.1 (-(125+(i.2.val:ℤ))-1) else 0
def signRaw:Node→ℤ
 | .inr (.inl i)=>southWord (block i)
 | _=>1
lemma ref_real(h:Fin 3)(i:Node):refVec h i=(refRaw h i:ℝ)/10^12:=by
 by_cases a:h.val=0 <;>rcases i with i|i|i <;>simp [refVec,refRaw,a,proposal,paired,sol,midval,northExtend]
lemma sign_real(i:Node):sgn i=(signRaw i:ℝ):=by
 rcases i with i|i|i
 · simp [sgn,signRaw]
 · cases hb : block i <;> simp [sgn,signRaw,poleSign,southWord,hb]
 · simp [sgn,signRaw]
theorem raw_labels_from_words (sour:∀j:Fin 250,condition .sour j.val)
 (massD:∀j:Fin 1009,condition .mass j.val) (p:Fin 505)(c:Bool)(h:Fin 3):
 signRaw (given (g:=middle 4) c p)*refRaw h (given c p)=extData h.val (ix c) p.val:=by
 by_cases n:p.val<125
 · let t:=p.val+(if c then 0 else 125)
   have ht:t<250:=by dsimp[t];split <;>omega
   obtain ⟨N,_,A,P⟩:=sour ⟨t,ht⟩
   have k:ix c*125+p.val=t:=by cases c <;>simp [ix,t,Nat.add_comm]
   simp only[given,dif_pos n,signRaw,one_mul,refRaw,extData,if_pos n,k]
   by_cases z:h.val=0 <;>by_cases o:h.val=1 <;>simp only[z,o,↓reduceIte]
   all_goals first | exact N.symm | exact A.symm | exact P.symm
 · by_cases so:380≤p.val
   · have up:middle 4+125≤p.val:=by rw[g_id];omega
     let t:=504-p.val+(if c then 0 else 125)
     have ht:t<250:=by dsimp[t];split <;>omega
     have S: southR[t]! = VS[t]!:=(sour ⟨t,ht⟩).2.1
     have k:ix c*125+(504-p.val)=t:=by cases c <;>simp [ix,t,Nat.add_comm]
     have tag:decide (t<125)=c:=by cases c <;> dsimp[t] <;>simpa using (by omega)
     have sg:southWord c=(if ix c=0 then -1 else 1):=by cases c <;>rfl
     have f:middle 4+249=504:=by rw[g_id]
     simp only[given,dif_neg n,dif_pos up,refRaw,signRaw,block,f,extData,if_neg n,if_neg (by omega:¬p.val<380),k]
     change southWord (decide (t<125))*(if h.val=0 then VS[t]! else 0)=_
     rw[tag,sg];split_ifs <;>simp_all only[S,mul_zero]
   · have up:¬middle 4+125≤p.val:=by rw[g_id];omega
     have eq:((-(125+((p.val-125:ℕ):ℤ))-1)%1009).toNat=1008-p.val:=by omega
     have m: massRaw[ix c*1009+(1008-p.val)]! = (if c then massReT else massReF)[1008-p.val]! :=
       (massD ⟨1008-p.val,by omega⟩) c
     simp only[given,dif_neg n,dif_neg up,refRaw,signRaw,one_mul,extData,if_neg n,
       if_pos (by omega:p.val<380),inWord,pop,eq,m]
#print axioms raw_labels_from_words
end
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
