import SphericalDesigns.PolarFFT954.Z10
import SphericalDesigns.LatitudePackedFFT
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxHeartbeats 0
set_option maxRecDepth 32768
def rawFinal(s:Bool):Array ℕ:=if s then zT10 else zF10
def realFar(i:ℕ):Bool:=
  decide ((Packed.word zT10 i).1.natAbs≤111 ∧ (Packed.word zF10 i).1.natAbs≤111)
private theorem e0 : ∀k:Fin 25, realFar (125+k.val)=true:=by decide +kernel
private theorem e1 : ∀k:Fin 25, realFar (150+k.val)=true:=by decide +kernel
private theorem e2 : ∀k:Fin 25, realFar (175+k.val)=true:=by decide +kernel
private theorem e3 : ∀k:Fin 25, realFar (200+k.val)=true:=by decide +kernel
private theorem e4 : ∀k:Fin 25, realFar (225+k.val)=true:=by decide +kernel
private theorem e5 : ∀k:Fin 25, realFar (250+k.val)=true:=by decide +kernel
private theorem e6 : ∀k:Fin 25, realFar (275+k.val)=true:=by decide +kernel
private theorem e7 : ∀k:Fin 25, realFar (300+k.val)=true:=by decide +kernel
private theorem e8 : ∀k:Fin 25, realFar (325+k.val)=true:=by decide +kernel
private theorem e9 : ∀k:Fin 25, realFar (350+k.val)=true:=by decide +kernel
private theorem e10 : ∀k:Fin 25, realFar (375+k.val)=true:=by decide +kernel
private theorem e11 : ∀k:Fin 25, realFar (400+k.val)=true:=by decide +kernel
private theorem e12 : ∀k:Fin 25, realFar (425+k.val)=true:=by decide +kernel
private theorem e13 : ∀k:Fin 25, realFar (450+k.val)=true:=by decide +kernel
private theorem e14 : ∀k:Fin 25, realFar (475+k.val)=true:=by decide +kernel
private theorem e15 : ∀k:Fin 25, realFar (500+k.val)=true:=by decide +kernel
private theorem e16 : ∀k:Fin 25, realFar (525+k.val)=true:=by decide +kernel
private theorem e17 : ∀k:Fin 25, realFar (550+k.val)=true:=by decide +kernel
private theorem e18 : ∀k:Fin 25, realFar (575+k.val)=true:=by decide +kernel
private theorem e19 : ∀k:Fin 25, realFar (600+k.val)=true:=by decide +kernel
private theorem e20 : ∀k:Fin 25, realFar (625+k.val)=true:=by decide +kernel
private theorem e21 : ∀k:Fin 25, realFar (650+k.val)=true:=by decide +kernel
private theorem e22 : ∀k:Fin 25, realFar (675+k.val)=true:=by decide +kernel
private theorem e23 : ∀k:Fin 25, realFar (700+k.val)=true:=by decide +kernel
private theorem e24 : ∀k:Fin 25, realFar (725+k.val)=true:=by decide +kernel
private theorem e25 : ∀k:Fin 25, realFar (750+k.val)=true:=by decide +kernel
private theorem e26 : ∀k:Fin 25, realFar (775+k.val)=true:=by decide +kernel
private theorem e27 : ∀k:Fin 25, realFar (800+k.val)=true:=by decide +kernel
private theorem e28 : ∀k:Fin 25, realFar (825+k.val)=true:=by decide +kernel
private theorem e29 : ∀k:Fin 25, realFar (850+k.val)=true:=by decide +kernel
private theorem e30 : ∀k:Fin 25, realFar (875+k.val)=true:=by decide +kernel
theorem far_word {j:ℕ}(lo:125≤j)(hi:j≤899)(s:Bool):|(Packed.word (rawFinal s) j).1|≤111:=by
 have h:(j-125)/25≤30:=by omega
 have q:realFar j=true:=by
  interval_cases d:(j-125)/25
  · simpa only[show 125+(j-125)%25=j by omega] using e0 ⟨(j-125)%25,by omega⟩
  · simpa only[show 150+(j-125)%25=j by omega] using e1 ⟨(j-125)%25,by omega⟩
  · simpa only[show 175+(j-125)%25=j by omega] using e2 ⟨(j-125)%25,by omega⟩
  · simpa only[show 200+(j-125)%25=j by omega] using e3 ⟨(j-125)%25,by omega⟩
  · simpa only[show 225+(j-125)%25=j by omega] using e4 ⟨(j-125)%25,by omega⟩
  · simpa only[show 250+(j-125)%25=j by omega] using e5 ⟨(j-125)%25,by omega⟩
  · simpa only[show 275+(j-125)%25=j by omega] using e6 ⟨(j-125)%25,by omega⟩
  · simpa only[show 300+(j-125)%25=j by omega] using e7 ⟨(j-125)%25,by omega⟩
  · simpa only[show 325+(j-125)%25=j by omega] using e8 ⟨(j-125)%25,by omega⟩
  · simpa only[show 350+(j-125)%25=j by omega] using e9 ⟨(j-125)%25,by omega⟩
  · simpa only[show 375+(j-125)%25=j by omega] using e10 ⟨(j-125)%25,by omega⟩
  · simpa only[show 400+(j-125)%25=j by omega] using e11 ⟨(j-125)%25,by omega⟩
  · simpa only[show 425+(j-125)%25=j by omega] using e12 ⟨(j-125)%25,by omega⟩
  · simpa only[show 450+(j-125)%25=j by omega] using e13 ⟨(j-125)%25,by omega⟩
  · simpa only[show 475+(j-125)%25=j by omega] using e14 ⟨(j-125)%25,by omega⟩
  · simpa only[show 500+(j-125)%25=j by omega] using e15 ⟨(j-125)%25,by omega⟩
  · simpa only[show 525+(j-125)%25=j by omega] using e16 ⟨(j-125)%25,by omega⟩
  · simpa only[show 550+(j-125)%25=j by omega] using e17 ⟨(j-125)%25,by omega⟩
  · simpa only[show 575+(j-125)%25=j by omega] using e18 ⟨(j-125)%25,by omega⟩
  · simpa only[show 600+(j-125)%25=j by omega] using e19 ⟨(j-125)%25,by omega⟩
  · simpa only[show 625+(j-125)%25=j by omega] using e20 ⟨(j-125)%25,by omega⟩
  · simpa only[show 650+(j-125)%25=j by omega] using e21 ⟨(j-125)%25,by omega⟩
  · simpa only[show 675+(j-125)%25=j by omega] using e22 ⟨(j-125)%25,by omega⟩
  · simpa only[show 700+(j-125)%25=j by omega] using e23 ⟨(j-125)%25,by omega⟩
  · simpa only[show 725+(j-125)%25=j by omega] using e24 ⟨(j-125)%25,by omega⟩
  · simpa only[show 750+(j-125)%25=j by omega] using e25 ⟨(j-125)%25,by omega⟩
  · simpa only[show 775+(j-125)%25=j by omega] using e26 ⟨(j-125)%25,by omega⟩
  · simpa only[show 800+(j-125)%25=j by omega] using e27 ⟨(j-125)%25,by omega⟩
  · simpa only[show 825+(j-125)%25=j by omega] using e28 ⟨(j-125)%25,by omega⟩
  · simpa only[show 850+(j-125)%25=j by omega] using e29 ⟨(j-125)%25,by omega⟩
  · simpa only[show 875+(j-125)%25=j by omega] using e30 ⟨(j-125)%25,by omega⟩
 have both:=of_decide_eq_true q
 rw[←Int.natCast_natAbs];apply Int.ofNat_le.mpr
 cases s
 · exact both.2
 · exact both.1
#print axioms far_word
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
