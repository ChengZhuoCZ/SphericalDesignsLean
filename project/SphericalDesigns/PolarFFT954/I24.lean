import SphericalDesigns.PolarFFT954.I240
import SphericalDesigns.PolarFFT954.I241
import SphericalDesigns.PolarFFT954.I242
import SphericalDesigns.PolarFFT954.I243
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input24:∀j:Fin 32,ok (768+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI240 ⟨j.val-0,by omega⟩; change ok (768+(j.val-0))=true at e; rwa[show 768+(j.val-0)=768+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI241 ⟨j.val-8,by omega⟩; change ok (776+(j.val-8))=true at e; rwa[show 776+(j.val-8)=768+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI242 ⟨j.val-16,by omega⟩; change ok (784+(j.val-16))=true at e; rwa[show 784+(j.val-16)=768+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI243 ⟨j.val-24,by omega⟩; change ok (792+(j.val-24))=true at e; rwa[show 792+(j.val-24)=768+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
