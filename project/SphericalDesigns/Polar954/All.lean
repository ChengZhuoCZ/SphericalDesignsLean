import SphericalDesigns.Polar954.G00
import SphericalDesigns.Polar954.G01
import SphericalDesigns.Polar954.G02
import SphericalDesigns.Polar954.G03
import SphericalDesigns.Polar954.G04
import SphericalDesigns.Polar954.G05
import SphericalDesigns.Polar954.G06
import SphericalDesigns.Polar954.G07
import SphericalDesigns.Polar954.G08
import SphericalDesigns.Polar954.G09
import SphericalDesigns.Polar954.G10
import SphericalDesigns.Polar954.G11
import SphericalDesigns.Polar954.G12
import SphericalDesigns.Polar954.G13
import SphericalDesigns.Polar954.G14
import SphericalDesigns.Polar954.G15
import SphericalDesigns.Polar954.G16
import SphericalDesigns.Polar954.G17
import SphericalDesigns.Polar954.G18
import SphericalDesigns.Polar954.G19
import SphericalDesigns.Polar954.G20
import SphericalDesigns.Polar954.G21
import SphericalDesigns.Polar954.G22
import SphericalDesigns.Polar954.G23
import SphericalDesigns.Polar954.G24
import SphericalDesigns.Polar954.G25
import SphericalDesigns.Polar954.G26
import SphericalDesigns.Polar954.G27
import SphericalDesigns.Polar954.G28
import SphericalDesigns.Polar954.G29
import SphericalDesigns.Polar954.G30
import SphericalDesigns.Polar954.G31
import SphericalDesigns.Polar954.G32
import SphericalDesigns.Polar954.G33
import SphericalDesigns.Polar954.G34
import SphericalDesigns.Polar954.G35
import SphericalDesigns.Polar954.G36
import SphericalDesigns.Polar954.G37
import SphericalDesigns.Polar954.G38
import SphericalDesigns.Polar954.G39
import SphericalDesigns.Polar954.G40
import SphericalDesigns.Polar954.G41
import SphericalDesigns.Polar954.G42
import SphericalDesigns.Polar954.G43
import SphericalDesigns.Polar954.G44
import SphericalDesigns.Polar954.G45
import SphericalDesigns.Polar954.G46
import SphericalDesigns.Polar954.G47
import SphericalDesigns.Polar954.G48
import SphericalDesigns.PolarSeedSymmetry
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid.C954
open SphereCert.Support BoxFFT Complex Real
set_option maxRecDepth 65536
def bucket49 : ℕ→Array (ℤ×ℤ)
| 0 => rows0
| 1 => rows1
| 2 => rows2
| 3 => rows3
| 4 => rows4
| 5 => rows5
| 6 => rows6
| 7 => rows7
| 8 => rows8
| 9 => rows9
| 10 => rows10
| 11 => rows11
| 12 => rows12
| 13 => rows13
| 14 => rows14
| 15 => rows15
| 16 => rows16
| 17 => rows17
| 18 => rows18
| 19 => rows19
| 20 => rows20
| 21 => rows21
| 22 => rows22
| 23 => rows23
| 24 => rows24
| 25 => rows25
| 26 => rows26
| 27 => rows27
| 28 => rows28
| 29 => rows29
| 30 => rows30
| 31 => rows31
| 32 => rows32
| 33 => rows33
| 34 => rows34
| 35 => rows35
| 36 => rows36
| 37 => rows37
| 38 => rows38
| 39 => rows39
| 40 => rows40
| 41 => rows41
| 42 => rows42
| 43 => rows43
| 44 => rows44
| 45 => rows45
| 46 => rows46
| 47 => rows47
| 48 => rows48
| _=>#[]
def trace49 (j:ℕ):ℤ×ℤ:=(bucket49 (j/32))[j%32]!
theorem traces49 (j:ℕ)(hj:j<1537):valid j (trace49 j)=true:=by
 have hq:j/32<49:=by omega
 generalize eq:j/32=q at hq
 interval_cases q
 · have hr:j%32<32:=by omega
   have ev:=good0 ⟨j%32,hr⟩
   change valid (0+j%32) rows0[j%32]! = true at ev
   rw[show 0+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good1 ⟨j%32,hr⟩
   change valid (32+j%32) rows1[j%32]! = true at ev
   rw[show 32+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good2 ⟨j%32,hr⟩
   change valid (64+j%32) rows2[j%32]! = true at ev
   rw[show 64+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good3 ⟨j%32,hr⟩
   change valid (96+j%32) rows3[j%32]! = true at ev
   rw[show 96+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good4 ⟨j%32,hr⟩
   change valid (128+j%32) rows4[j%32]! = true at ev
   rw[show 128+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good5 ⟨j%32,hr⟩
   change valid (160+j%32) rows5[j%32]! = true at ev
   rw[show 160+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good6 ⟨j%32,hr⟩
   change valid (192+j%32) rows6[j%32]! = true at ev
   rw[show 192+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good7 ⟨j%32,hr⟩
   change valid (224+j%32) rows7[j%32]! = true at ev
   rw[show 224+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good8 ⟨j%32,hr⟩
   change valid (256+j%32) rows8[j%32]! = true at ev
   rw[show 256+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good9 ⟨j%32,hr⟩
   change valid (288+j%32) rows9[j%32]! = true at ev
   rw[show 288+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good10 ⟨j%32,hr⟩
   change valid (320+j%32) rows10[j%32]! = true at ev
   rw[show 320+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good11 ⟨j%32,hr⟩
   change valid (352+j%32) rows11[j%32]! = true at ev
   rw[show 352+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good12 ⟨j%32,hr⟩
   change valid (384+j%32) rows12[j%32]! = true at ev
   rw[show 384+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good13 ⟨j%32,hr⟩
   change valid (416+j%32) rows13[j%32]! = true at ev
   rw[show 416+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good14 ⟨j%32,hr⟩
   change valid (448+j%32) rows14[j%32]! = true at ev
   rw[show 448+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good15 ⟨j%32,hr⟩
   change valid (480+j%32) rows15[j%32]! = true at ev
   rw[show 480+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good16 ⟨j%32,hr⟩
   change valid (512+j%32) rows16[j%32]! = true at ev
   rw[show 512+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good17 ⟨j%32,hr⟩
   change valid (544+j%32) rows17[j%32]! = true at ev
   rw[show 544+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good18 ⟨j%32,hr⟩
   change valid (576+j%32) rows18[j%32]! = true at ev
   rw[show 576+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good19 ⟨j%32,hr⟩
   change valid (608+j%32) rows19[j%32]! = true at ev
   rw[show 608+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good20 ⟨j%32,hr⟩
   change valid (640+j%32) rows20[j%32]! = true at ev
   rw[show 640+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good21 ⟨j%32,hr⟩
   change valid (672+j%32) rows21[j%32]! = true at ev
   rw[show 672+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good22 ⟨j%32,hr⟩
   change valid (704+j%32) rows22[j%32]! = true at ev
   rw[show 704+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good23 ⟨j%32,hr⟩
   change valid (736+j%32) rows23[j%32]! = true at ev
   rw[show 736+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good24 ⟨j%32,hr⟩
   change valid (768+j%32) rows24[j%32]! = true at ev
   rw[show 768+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good25 ⟨j%32,hr⟩
   change valid (800+j%32) rows25[j%32]! = true at ev
   rw[show 800+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good26 ⟨j%32,hr⟩
   change valid (832+j%32) rows26[j%32]! = true at ev
   rw[show 832+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good27 ⟨j%32,hr⟩
   change valid (864+j%32) rows27[j%32]! = true at ev
   rw[show 864+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good28 ⟨j%32,hr⟩
   change valid (896+j%32) rows28[j%32]! = true at ev
   rw[show 896+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good29 ⟨j%32,hr⟩
   change valid (928+j%32) rows29[j%32]! = true at ev
   rw[show 928+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good30 ⟨j%32,hr⟩
   change valid (960+j%32) rows30[j%32]! = true at ev
   rw[show 960+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good31 ⟨j%32,hr⟩
   change valid (992+j%32) rows31[j%32]! = true at ev
   rw[show 992+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good32 ⟨j%32,hr⟩
   change valid (1024+j%32) rows32[j%32]! = true at ev
   rw[show 1024+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good33 ⟨j%32,hr⟩
   change valid (1056+j%32) rows33[j%32]! = true at ev
   rw[show 1056+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good34 ⟨j%32,hr⟩
   change valid (1088+j%32) rows34[j%32]! = true at ev
   rw[show 1088+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good35 ⟨j%32,hr⟩
   change valid (1120+j%32) rows35[j%32]! = true at ev
   rw[show 1120+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good36 ⟨j%32,hr⟩
   change valid (1152+j%32) rows36[j%32]! = true at ev
   rw[show 1152+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good37 ⟨j%32,hr⟩
   change valid (1184+j%32) rows37[j%32]! = true at ev
   rw[show 1184+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good38 ⟨j%32,hr⟩
   change valid (1216+j%32) rows38[j%32]! = true at ev
   rw[show 1216+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good39 ⟨j%32,hr⟩
   change valid (1248+j%32) rows39[j%32]! = true at ev
   rw[show 1248+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good40 ⟨j%32,hr⟩
   change valid (1280+j%32) rows40[j%32]! = true at ev
   rw[show 1280+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good41 ⟨j%32,hr⟩
   change valid (1312+j%32) rows41[j%32]! = true at ev
   rw[show 1312+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good42 ⟨j%32,hr⟩
   change valid (1344+j%32) rows42[j%32]! = true at ev
   rw[show 1344+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good43 ⟨j%32,hr⟩
   change valid (1376+j%32) rows43[j%32]! = true at ev
   rw[show 1376+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good44 ⟨j%32,hr⟩
   change valid (1408+j%32) rows44[j%32]! = true at ev
   rw[show 1408+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good45 ⟨j%32,hr⟩
   change valid (1440+j%32) rows45[j%32]! = true at ev
   rw[show 1440+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good46 ⟨j%32,hr⟩
   change valid (1472+j%32) rows46[j%32]! = true at ev
   rw[show 1472+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<32:=by omega
   have ev:=good47 ⟨j%32,hr⟩
   change valid (1504+j%32) rows47[j%32]! = true at ev
   rw[show 1504+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
 · have hr:j%32<1:=by omega
   have ev:=good48 ⟨j%32,hr⟩
   change valid (1536+j%32) rows48[j%32]! = true at ev
   rw[show 1536+j%32=j by omega] at ev
   simpa only[trace49,eq,bucket49] using ev
theorem signed_grid49 (j:ℤ)(hs: j.natAbs<1537) :
 Holds B (if j<0 then conjugate (broadC (trace49 j.natAbs)) else broadC (trace49 j.natAbs)) (gRaw 954 ((1009/954:ℚ):ℝ) ((j:ℝ)/1024)):=by
 have t:=box_given (candidate j.natAbs (by omega) (trace49 j.natAbs) (traces49 _ hs))
 cases j with
 | ofNat p=>simpa[x] using t
 | negSucc p=>
   simp only[Int.natAbs_negSucc,Int.negSucc_lt_zero,ite_true]
   simp only[Int.natAbs_negSucc] at t
   have ht:=hcj t;rw[←reflected_raw] at ht
   convert ht using 2 <;> simp[x,Int.negSucc_eq] <;> ring
#print axioms signed_grid49
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.PolarGrid.C954
