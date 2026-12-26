import SphericalDesigns.PolarFFT954.I150
import SphericalDesigns.PolarFFT954.I151
import SphericalDesigns.PolarFFT954.I152
import SphericalDesigns.PolarFFT954.I153
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
set_option maxRecDepth 131072
theorem input15:∀j:Fin 32,ok (480+j.val)=true:=by
 intro j
 by_cases h0:j.val<8
 · have e:=sI150 ⟨j.val-0,by omega⟩; change ok (480+(j.val-0))=true at e; rwa[show 480+(j.val-0)=480+j.val by omega] at e
 by_cases h8:j.val<16
 · have e:=sI151 ⟨j.val-8,by omega⟩; change ok (488+(j.val-8))=true at e; rwa[show 488+(j.val-8)=480+j.val by omega] at e
 by_cases h16:j.val<24
 · have e:=sI152 ⟨j.val-16,by omega⟩; change ok (496+(j.val-16))=true at e; rwa[show 496+(j.val-16)=480+j.val by omega] at e
 by_cases h24:j.val<32
 · have e:=sI153 ⟨j.val-24,by omega⟩; change ok (504+(j.val-24))=true at e; rwa[show 504+(j.val-24)=480+j.val by omega] at e
 omega
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
