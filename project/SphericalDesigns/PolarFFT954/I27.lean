import SphericalDesigns.PolarFFT954.I270
import SphericalDesigns.PolarFFT954.I271
import SphericalDesigns.PolarFFT954.I272
import SphericalDesigns.PolarFFT954.I273
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input27:∀j:Fin 32,ok (864+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI270 ⟨j.val-0,by omega⟩; change ok (864+(j.val-0))=true at e; rwa[show 864+(j.val-0)=864+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI271 ⟨j.val-8,by omega⟩; change ok (872+(j.val-8))=true at e; rwa[show 872+(j.val-8)=864+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI272 ⟨j.val-16,by omega⟩; change ok (880+(j.val-16))=true at e; rwa[show 880+(j.val-16)=864+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI273 ⟨j.val-24,by omega⟩; change ok (888+(j.val-24))=true at e; rwa[show 888+(j.val-24)=864+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
