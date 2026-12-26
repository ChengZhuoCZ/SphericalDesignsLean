import SphericalDesigns.PolarFFT954.I300
import SphericalDesigns.PolarFFT954.I301
import SphericalDesigns.PolarFFT954.I302
import SphericalDesigns.PolarFFT954.I303
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input30:∀j:Fin 32,ok (960+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI300 ⟨j.val-0,by omega⟩; change ok (960+(j.val-0))=true at e; rwa[show 960+(j.val-0)=960+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI301 ⟨j.val-8,by omega⟩; change ok (968+(j.val-8))=true at e; rwa[show 968+(j.val-8)=960+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI302 ⟨j.val-16,by omega⟩; change ok (976+(j.val-16))=true at e; rwa[show 976+(j.val-16)=960+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI303 ⟨j.val-24,by omega⟩; change ok (984+(j.val-24))=true at e; rwa[show 984+(j.val-24)=960+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
