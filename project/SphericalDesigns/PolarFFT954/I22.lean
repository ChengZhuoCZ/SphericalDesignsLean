import SphericalDesigns.PolarFFT954.I220
import SphericalDesigns.PolarFFT954.I221
import SphericalDesigns.PolarFFT954.I222
import SphericalDesigns.PolarFFT954.I223
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input22:∀j:Fin 32,ok (704+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI220 ⟨j.val-0,by omega⟩; change ok (704+(j.val-0))=true at e; rwa[show 704+(j.val-0)=704+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI221 ⟨j.val-8,by omega⟩; change ok (712+(j.val-8))=true at e; rwa[show 712+(j.val-8)=704+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI222 ⟨j.val-16,by omega⟩; change ok (720+(j.val-16))=true at e; rwa[show 720+(j.val-16)=704+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI223 ⟨j.val-24,by omega⟩; change ok (728+(j.val-24))=true at e; rwa[show 728+(j.val-24)=704+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
