import SphericalDesigns.PolarFFT954.I290
import SphericalDesigns.PolarFFT954.I291
import SphericalDesigns.PolarFFT954.I292
import SphericalDesigns.PolarFFT954.I293
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input29:∀j:Fin 32,ok (928+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI290 ⟨j.val-0,by omega⟩; change ok (928+(j.val-0))=true at e; rwa[show 928+(j.val-0)=928+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI291 ⟨j.val-8,by omega⟩; change ok (936+(j.val-8))=true at e; rwa[show 936+(j.val-8)=928+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI292 ⟨j.val-16,by omega⟩; change ok (944+(j.val-16))=true at e; rwa[show 944+(j.val-16)=928+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI293 ⟨j.val-24,by omega⟩; change ok (952+(j.val-24))=true at e; rwa[show 952+(j.val-24)=928+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
