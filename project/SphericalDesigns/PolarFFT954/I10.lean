import SphericalDesigns.PolarFFT954.I100
import SphericalDesigns.PolarFFT954.I101
import SphericalDesigns.PolarFFT954.I102
import SphericalDesigns.PolarFFT954.I103
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input10:∀j:Fin 32,ok (320+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI100 ⟨j.val-0,by omega⟩; change ok (320+(j.val-0))=true at e; rwa[show 320+(j.val-0)=320+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI101 ⟨j.val-8,by omega⟩; change ok (328+(j.val-8))=true at e; rwa[show 328+(j.val-8)=320+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI102 ⟨j.val-16,by omega⟩; change ok (336+(j.val-16))=true at e; rwa[show 336+(j.val-16)=320+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI103 ⟨j.val-24,by omega⟩; change ok (344+(j.val-24))=true at e; rwa[show 344+(j.val-24)=320+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
