import SphericalDesigns.PolarFFT954.I310
import SphericalDesigns.PolarFFT954.I311
import SphericalDesigns.PolarFFT954.I312
import SphericalDesigns.PolarFFT954.I313
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input31:∀j:Fin 32,ok (992+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI310 ⟨j.val-0,by omega⟩; change ok (992+(j.val-0))=true at e; rwa[show 992+(j.val-0)=992+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI311 ⟨j.val-8,by omega⟩; change ok (1000+(j.val-8))=true at e; rwa[show 1000+(j.val-8)=992+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI312 ⟨j.val-16,by omega⟩; change ok (1008+(j.val-16))=true at e; rwa[show 1008+(j.val-16)=992+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI313 ⟨j.val-24,by omega⟩; change ok (1016+(j.val-24))=true at e; rwa[show 1016+(j.val-24)=992+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
