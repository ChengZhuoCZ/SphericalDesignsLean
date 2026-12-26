import SphericalDesigns.PolarFFT954.I250
import SphericalDesigns.PolarFFT954.I251
import SphericalDesigns.PolarFFT954.I252
import SphericalDesigns.PolarFFT954.I253
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input25:∀j:Fin 32,ok (800+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI250 ⟨j.val-0,by omega⟩; change ok (800+(j.val-0))=true at e; rwa[show 800+(j.val-0)=800+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI251 ⟨j.val-8,by omega⟩; change ok (808+(j.val-8))=true at e; rwa[show 808+(j.val-8)=800+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI252 ⟨j.val-16,by omega⟩; change ok (816+(j.val-16))=true at e; rwa[show 816+(j.val-16)=800+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI253 ⟨j.val-24,by omega⟩; change ok (824+(j.val-24))=true at e; rwa[show 824+(j.val-24)=800+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
