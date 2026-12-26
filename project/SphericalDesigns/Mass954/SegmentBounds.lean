import SphericalDesigns.Mass954.V00
import SphericalDesigns.Mass954.V01
import SphericalDesigns.Mass954.V02
import SphericalDesigns.Mass954.V03
import SphericalDesigns.Mass954.V04
import SphericalDesigns.Mass954.V05
import SphericalDesigns.Mass954.V06
import SphericalDesigns.Mass954.V07
import SphericalDesigns.Mass954.V08
import SphericalDesigns.Mass954.V09
import SphericalDesigns.Mass954.V10
import SphericalDesigns.Mass954.V11
import SphericalDesigns.Mass954.V12
import SphericalDesigns.Mass954.V13
import SphericalDesigns.Mass954.V14
import SphericalDesigns.Mass954.V15
import Mathlib.Data.Int.Basic
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
set_option maxHeartbeats 1500000
set_option maxRecDepth 65536
theorem all_stop(s:Bool)(j:Fin 250):Fast.stop s j.val:=by
 by_cases h0:j.val<16
 · have e:=Fast.stop00 s ⟨j.val-0,by omega⟩
   change Fast.stop s (0+(j.val-0)) at e
   rwa[show 0+(j.val-0)=j.val by omega] at e
 by_cases h1:j.val<32
 · have e:=Fast.stop01 s ⟨j.val-16,by omega⟩
   change Fast.stop s (16+(j.val-16)) at e
   rwa[show 16+(j.val-16)=j.val by omega] at e
 by_cases h2:j.val<48
 · have e:=Fast.stop02 s ⟨j.val-32,by omega⟩
   change Fast.stop s (32+(j.val-32)) at e
   rwa[show 32+(j.val-32)=j.val by omega] at e
 by_cases h3:j.val<64
 · have e:=Fast.stop03 s ⟨j.val-48,by omega⟩
   change Fast.stop s (48+(j.val-48)) at e
   rwa[show 48+(j.val-48)=j.val by omega] at e
 by_cases h4:j.val<80
 · have e:=Fast.stop04 s ⟨j.val-64,by omega⟩
   change Fast.stop s (64+(j.val-64)) at e
   rwa[show 64+(j.val-64)=j.val by omega] at e
 by_cases h5:j.val<96
 · have e:=Fast.stop05 s ⟨j.val-80,by omega⟩
   change Fast.stop s (80+(j.val-80)) at e
   rwa[show 80+(j.val-80)=j.val by omega] at e
 by_cases h6:j.val<112
 · have e:=Fast.stop06 s ⟨j.val-96,by omega⟩
   change Fast.stop s (96+(j.val-96)) at e
   rwa[show 96+(j.val-96)=j.val by omega] at e
 by_cases h7:j.val<128
 · have e:=Fast.stop07 s ⟨j.val-112,by omega⟩
   change Fast.stop s (112+(j.val-112)) at e
   rwa[show 112+(j.val-112)=j.val by omega] at e
 by_cases h8:j.val<144
 · have e:=Fast.stop08 s ⟨j.val-128,by omega⟩
   change Fast.stop s (128+(j.val-128)) at e
   rwa[show 128+(j.val-128)=j.val by omega] at e
 by_cases h9:j.val<160
 · have e:=Fast.stop09 s ⟨j.val-144,by omega⟩
   change Fast.stop s (144+(j.val-144)) at e
   rwa[show 144+(j.val-144)=j.val by omega] at e
 by_cases h10:j.val<176
 · have e:=Fast.stop10 s ⟨j.val-160,by omega⟩
   change Fast.stop s (160+(j.val-160)) at e
   rwa[show 160+(j.val-160)=j.val by omega] at e
 by_cases h11:j.val<192
 · have e:=Fast.stop11 s ⟨j.val-176,by omega⟩
   change Fast.stop s (176+(j.val-176)) at e
   rwa[show 176+(j.val-176)=j.val by omega] at e
 by_cases h12:j.val<208
 · have e:=Fast.stop12 s ⟨j.val-192,by omega⟩
   change Fast.stop s (192+(j.val-192)) at e
   rwa[show 192+(j.val-192)=j.val by omega] at e
 by_cases h13:j.val<224
 · have e:=Fast.stop13 s ⟨j.val-208,by omega⟩
   change Fast.stop s (208+(j.val-208)) at e
   rwa[show 208+(j.val-208)=j.val by omega] at e
 by_cases h14:j.val<240
 · have e:=Fast.stop14 s ⟨j.val-224,by omega⟩
   change Fast.stop s (224+(j.val-224)) at e
   rwa[show 224+(j.val-224)=j.val by omega] at e
 by_cases h15:j.val<250
 · have e:=Fast.stop15 s ⟨j.val-240,by omega⟩
   change Fast.stop s (240+(j.val-240)) at e
   rwa[show 240+(j.val-240)=j.val by omega] at e
 omega
theorem all_coreB(j:Fin 255):Fast.coreB j.val:=by
 by_cases h0:j.val<16
 · have e:=Fast.coreB00 ⟨j.val-0,by omega⟩
   change Fast.coreB (0+(j.val-0)) at e
   rwa[show 0+(j.val-0)=j.val by omega] at e
 by_cases h1:j.val<32
 · have e:=Fast.coreB01 ⟨j.val-16,by omega⟩
   change Fast.coreB (16+(j.val-16)) at e
   rwa[show 16+(j.val-16)=j.val by omega] at e
 by_cases h2:j.val<48
 · have e:=Fast.coreB02 ⟨j.val-32,by omega⟩
   change Fast.coreB (32+(j.val-32)) at e
   rwa[show 32+(j.val-32)=j.val by omega] at e
 by_cases h3:j.val<64
 · have e:=Fast.coreB03 ⟨j.val-48,by omega⟩
   change Fast.coreB (48+(j.val-48)) at e
   rwa[show 48+(j.val-48)=j.val by omega] at e
 by_cases h4:j.val<80
 · have e:=Fast.coreB04 ⟨j.val-64,by omega⟩
   change Fast.coreB (64+(j.val-64)) at e
   rwa[show 64+(j.val-64)=j.val by omega] at e
 by_cases h5:j.val<96
 · have e:=Fast.coreB05 ⟨j.val-80,by omega⟩
   change Fast.coreB (80+(j.val-80)) at e
   rwa[show 80+(j.val-80)=j.val by omega] at e
 by_cases h6:j.val<112
 · have e:=Fast.coreB06 ⟨j.val-96,by omega⟩
   change Fast.coreB (96+(j.val-96)) at e
   rwa[show 96+(j.val-96)=j.val by omega] at e
 by_cases h7:j.val<128
 · have e:=Fast.coreB07 ⟨j.val-112,by omega⟩
   change Fast.coreB (112+(j.val-112)) at e
   rwa[show 112+(j.val-112)=j.val by omega] at e
 by_cases h8:j.val<144
 · have e:=Fast.coreB08 ⟨j.val-128,by omega⟩
   change Fast.coreB (128+(j.val-128)) at e
   rwa[show 128+(j.val-128)=j.val by omega] at e
 by_cases h9:j.val<160
 · have e:=Fast.coreB09 ⟨j.val-144,by omega⟩
   change Fast.coreB (144+(j.val-144)) at e
   rwa[show 144+(j.val-144)=j.val by omega] at e
 by_cases h10:j.val<176
 · have e:=Fast.coreB10 ⟨j.val-160,by omega⟩
   change Fast.coreB (160+(j.val-160)) at e
   rwa[show 160+(j.val-160)=j.val by omega] at e
 by_cases h11:j.val<192
 · have e:=Fast.coreB11 ⟨j.val-176,by omega⟩
   change Fast.coreB (176+(j.val-176)) at e
   rwa[show 176+(j.val-176)=j.val by omega] at e
 by_cases h12:j.val<208
 · have e:=Fast.coreB12 ⟨j.val-192,by omega⟩
   change Fast.coreB (192+(j.val-192)) at e
   rwa[show 192+(j.val-192)=j.val by omega] at e
 by_cases h13:j.val<224
 · have e:=Fast.coreB13 ⟨j.val-208,by omega⟩
   change Fast.coreB (208+(j.val-208)) at e
   rwa[show 208+(j.val-208)=j.val by omega] at e
 by_cases h14:j.val<240
 · have e:=Fast.coreB14 ⟨j.val-224,by omega⟩
   change Fast.coreB (224+(j.val-224)) at e
   rwa[show 224+(j.val-224)=j.val by omega] at e
 by_cases h15:j.val<255
 · have e:=Fast.coreB15 ⟨j.val-240,by omega⟩
   change Fast.coreB (240+(j.val-240)) at e
   rwa[show 240+(j.val-240)=j.val by omega] at e
 omega
end SphericalDesigns.Construction.Latitude.PhysicalMass954
