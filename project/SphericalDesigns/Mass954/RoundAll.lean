import SphericalDesigns.Mass954.U00
import SphericalDesigns.Mass954.U01
import SphericalDesigns.Mass954.U02
import SphericalDesigns.Mass954.U03
import SphericalDesigns.Mass954.U04
import SphericalDesigns.Mass954.U05
import SphericalDesigns.Mass954.U06
import SphericalDesigns.Mass954.U07
import SphericalDesigns.Mass954.U08
import SphericalDesigns.Mass954.U09
import SphericalDesigns.Mass954.U10
import SphericalDesigns.Mass954.U11
import SphericalDesigns.Mass954.U12
import SphericalDesigns.Mass954.U13
import SphericalDesigns.Mass954.U14
import SphericalDesigns.Mass954.U15
import SphericalDesigns.Mass954.U16
import SphericalDesigns.Mass954.U17
import SphericalDesigns.Mass954.U18
import SphericalDesigns.Mass954.U19
import SphericalDesigns.Mass954.U20
import SphericalDesigns.Mass954.U21
import SphericalDesigns.Mass954.U22
import SphericalDesigns.Mass954.U23
import SphericalDesigns.Mass954.U24
import SphericalDesigns.Mass954.U25
import SphericalDesigns.Mass954.U26
import SphericalDesigns.Mass954.U27
import SphericalDesigns.Mass954.U28
import SphericalDesigns.Mass954.U29
import SphericalDesigns.Mass954.U30
import SphericalDesigns.Mass954.U31
import Mathlib.Data.Int.Basic
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954
set_option maxRecDepth 65536
set_option maxHeartbeats 1000000
theorem check_all(c:Bool)(i:Fin 1009):Fast.trueRound c i.val:=by
 by_cases h0:i.val<32
 · have e:=Fast.check00 c ⟨i.val-0,by omega⟩
   change Fast.trueRound c (0+(i.val-0)) at e
   rwa[show 0+(i.val-0)=i.val by omega] at e
 by_cases h1:i.val<64
 · have e:=Fast.check01 c ⟨i.val-32,by omega⟩
   change Fast.trueRound c (32+(i.val-32)) at e
   rwa[show 32+(i.val-32)=i.val by omega] at e
 by_cases h2:i.val<96
 · have e:=Fast.check02 c ⟨i.val-64,by omega⟩
   change Fast.trueRound c (64+(i.val-64)) at e
   rwa[show 64+(i.val-64)=i.val by omega] at e
 by_cases h3:i.val<128
 · have e:=Fast.check03 c ⟨i.val-96,by omega⟩
   change Fast.trueRound c (96+(i.val-96)) at e
   rwa[show 96+(i.val-96)=i.val by omega] at e
 by_cases h4:i.val<160
 · have e:=Fast.check04 c ⟨i.val-128,by omega⟩
   change Fast.trueRound c (128+(i.val-128)) at e
   rwa[show 128+(i.val-128)=i.val by omega] at e
 by_cases h5:i.val<192
 · have e:=Fast.check05 c ⟨i.val-160,by omega⟩
   change Fast.trueRound c (160+(i.val-160)) at e
   rwa[show 160+(i.val-160)=i.val by omega] at e
 by_cases h6:i.val<224
 · have e:=Fast.check06 c ⟨i.val-192,by omega⟩
   change Fast.trueRound c (192+(i.val-192)) at e
   rwa[show 192+(i.val-192)=i.val by omega] at e
 by_cases h7:i.val<256
 · have e:=Fast.check07 c ⟨i.val-224,by omega⟩
   change Fast.trueRound c (224+(i.val-224)) at e
   rwa[show 224+(i.val-224)=i.val by omega] at e
 by_cases h8:i.val<288
 · have e:=Fast.check08 c ⟨i.val-256,by omega⟩
   change Fast.trueRound c (256+(i.val-256)) at e
   rwa[show 256+(i.val-256)=i.val by omega] at e
 by_cases h9:i.val<320
 · have e:=Fast.check09 c ⟨i.val-288,by omega⟩
   change Fast.trueRound c (288+(i.val-288)) at e
   rwa[show 288+(i.val-288)=i.val by omega] at e
 by_cases h10:i.val<352
 · have e:=Fast.check10 c ⟨i.val-320,by omega⟩
   change Fast.trueRound c (320+(i.val-320)) at e
   rwa[show 320+(i.val-320)=i.val by omega] at e
 by_cases h11:i.val<384
 · have e:=Fast.check11 c ⟨i.val-352,by omega⟩
   change Fast.trueRound c (352+(i.val-352)) at e
   rwa[show 352+(i.val-352)=i.val by omega] at e
 by_cases h12:i.val<416
 · have e:=Fast.check12 c ⟨i.val-384,by omega⟩
   change Fast.trueRound c (384+(i.val-384)) at e
   rwa[show 384+(i.val-384)=i.val by omega] at e
 by_cases h13:i.val<448
 · have e:=Fast.check13 c ⟨i.val-416,by omega⟩
   change Fast.trueRound c (416+(i.val-416)) at e
   rwa[show 416+(i.val-416)=i.val by omega] at e
 by_cases h14:i.val<480
 · have e:=Fast.check14 c ⟨i.val-448,by omega⟩
   change Fast.trueRound c (448+(i.val-448)) at e
   rwa[show 448+(i.val-448)=i.val by omega] at e
 by_cases h15:i.val<512
 · have e:=Fast.check15 c ⟨i.val-480,by omega⟩
   change Fast.trueRound c (480+(i.val-480)) at e
   rwa[show 480+(i.val-480)=i.val by omega] at e
 by_cases h16:i.val<544
 · have e:=Fast.check16 c ⟨i.val-512,by omega⟩
   change Fast.trueRound c (512+(i.val-512)) at e
   rwa[show 512+(i.val-512)=i.val by omega] at e
 by_cases h17:i.val<576
 · have e:=Fast.check17 c ⟨i.val-544,by omega⟩
   change Fast.trueRound c (544+(i.val-544)) at e
   rwa[show 544+(i.val-544)=i.val by omega] at e
 by_cases h18:i.val<608
 · have e:=Fast.check18 c ⟨i.val-576,by omega⟩
   change Fast.trueRound c (576+(i.val-576)) at e
   rwa[show 576+(i.val-576)=i.val by omega] at e
 by_cases h19:i.val<640
 · have e:=Fast.check19 c ⟨i.val-608,by omega⟩
   change Fast.trueRound c (608+(i.val-608)) at e
   rwa[show 608+(i.val-608)=i.val by omega] at e
 by_cases h20:i.val<672
 · have e:=Fast.check20 c ⟨i.val-640,by omega⟩
   change Fast.trueRound c (640+(i.val-640)) at e
   rwa[show 640+(i.val-640)=i.val by omega] at e
 by_cases h21:i.val<704
 · have e:=Fast.check21 c ⟨i.val-672,by omega⟩
   change Fast.trueRound c (672+(i.val-672)) at e
   rwa[show 672+(i.val-672)=i.val by omega] at e
 by_cases h22:i.val<736
 · have e:=Fast.check22 c ⟨i.val-704,by omega⟩
   change Fast.trueRound c (704+(i.val-704)) at e
   rwa[show 704+(i.val-704)=i.val by omega] at e
 by_cases h23:i.val<768
 · have e:=Fast.check23 c ⟨i.val-736,by omega⟩
   change Fast.trueRound c (736+(i.val-736)) at e
   rwa[show 736+(i.val-736)=i.val by omega] at e
 by_cases h24:i.val<800
 · have e:=Fast.check24 c ⟨i.val-768,by omega⟩
   change Fast.trueRound c (768+(i.val-768)) at e
   rwa[show 768+(i.val-768)=i.val by omega] at e
 by_cases h25:i.val<832
 · have e:=Fast.check25 c ⟨i.val-800,by omega⟩
   change Fast.trueRound c (800+(i.val-800)) at e
   rwa[show 800+(i.val-800)=i.val by omega] at e
 by_cases h26:i.val<864
 · have e:=Fast.check26 c ⟨i.val-832,by omega⟩
   change Fast.trueRound c (832+(i.val-832)) at e
   rwa[show 832+(i.val-832)=i.val by omega] at e
 by_cases h27:i.val<896
 · have e:=Fast.check27 c ⟨i.val-864,by omega⟩
   change Fast.trueRound c (864+(i.val-864)) at e
   rwa[show 864+(i.val-864)=i.val by omega] at e
 by_cases h28:i.val<928
 · have e:=Fast.check28 c ⟨i.val-896,by omega⟩
   change Fast.trueRound c (896+(i.val-896)) at e
   rwa[show 896+(i.val-896)=i.val by omega] at e
 by_cases h29:i.val<960
 · have e:=Fast.check29 c ⟨i.val-928,by omega⟩
   change Fast.trueRound c (928+(i.val-928)) at e
   rwa[show 928+(i.val-928)=i.val by omega] at e
 by_cases h30:i.val<992
 · have e:=Fast.check30 c ⟨i.val-960,by omega⟩
   change Fast.trueRound c (960+(i.val-960)) at e
   rwa[show 960+(i.val-960)=i.val by omega] at e
 by_cases h31:i.val<1009
 · have e:=Fast.check31 c ⟨i.val-992,by omega⟩
   change Fast.trueRound c (992+(i.val-992)) at e
   rwa[show 992+(i.val-992)=i.val by omega] at e
 omega
end SphericalDesigns.Construction.Latitude.PhysicalMass954
