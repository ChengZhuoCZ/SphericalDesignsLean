import SphericalDesigns.PolarFFT954.I00
import SphericalDesigns.PolarFFT954.I01
import SphericalDesigns.PolarFFT954.I02
import SphericalDesigns.PolarFFT954.I03
import SphericalDesigns.PolarFFT954.I04
import SphericalDesigns.PolarFFT954.I05
import SphericalDesigns.PolarFFT954.I06
import SphericalDesigns.PolarFFT954.I07
import SphericalDesigns.PolarFFT954.I08
import SphericalDesigns.PolarFFT954.I09
import SphericalDesigns.PolarFFT954.I10
import SphericalDesigns.PolarFFT954.I11
import SphericalDesigns.PolarFFT954.I12
import SphericalDesigns.PolarFFT954.I13
import SphericalDesigns.PolarFFT954.I14
import SphericalDesigns.PolarFFT954.I15
import SphericalDesigns.PolarFFT954.I16
import SphericalDesigns.PolarFFT954.I17
import SphericalDesigns.PolarFFT954.I18
import SphericalDesigns.PolarFFT954.I19
import SphericalDesigns.PolarFFT954.I20
import SphericalDesigns.PolarFFT954.I21
import SphericalDesigns.PolarFFT954.I22
import SphericalDesigns.PolarFFT954.I23
import SphericalDesigns.PolarFFT954.I24
import SphericalDesigns.PolarFFT954.I25
import SphericalDesigns.PolarFFT954.I26
import SphericalDesigns.PolarFFT954.I27
import SphericalDesigns.PolarFFT954.I28
import SphericalDesigns.PolarFFT954.I29
import SphericalDesigns.PolarFFT954.I30
import SphericalDesigns.PolarFFT954.I31
namespace SphericalDesigns.Construction.BoxFFT.Polar954FFT
theorem everyInput(j:ℕ)(h:j<1024):ok j=true:=by
 have hq:j/32<32:=by omega
 generalize eq:j/32=q at hq
 have hr:j%32<32:=by omega
 interval_cases q
 · have v:=input0 ⟨j%32,hr⟩;change ok (0+j%32)=true at v;rw[show 0+j%32=j by omega] at v;exact v
 · have v:=input1 ⟨j%32,hr⟩;change ok (32+j%32)=true at v;rw[show 32+j%32=j by omega] at v;exact v
 · have v:=input2 ⟨j%32,hr⟩;change ok (64+j%32)=true at v;rw[show 64+j%32=j by omega] at v;exact v
 · have v:=input3 ⟨j%32,hr⟩;change ok (96+j%32)=true at v;rw[show 96+j%32=j by omega] at v;exact v
 · have v:=input4 ⟨j%32,hr⟩;change ok (128+j%32)=true at v;rw[show 128+j%32=j by omega] at v;exact v
 · have v:=input5 ⟨j%32,hr⟩;change ok (160+j%32)=true at v;rw[show 160+j%32=j by omega] at v;exact v
 · have v:=input6 ⟨j%32,hr⟩;change ok (192+j%32)=true at v;rw[show 192+j%32=j by omega] at v;exact v
 · have v:=input7 ⟨j%32,hr⟩;change ok (224+j%32)=true at v;rw[show 224+j%32=j by omega] at v;exact v
 · have v:=input8 ⟨j%32,hr⟩;change ok (256+j%32)=true at v;rw[show 256+j%32=j by omega] at v;exact v
 · have v:=input9 ⟨j%32,hr⟩;change ok (288+j%32)=true at v;rw[show 288+j%32=j by omega] at v;exact v
 · have v:=input10 ⟨j%32,hr⟩;change ok (320+j%32)=true at v;rw[show 320+j%32=j by omega] at v;exact v
 · have v:=input11 ⟨j%32,hr⟩;change ok (352+j%32)=true at v;rw[show 352+j%32=j by omega] at v;exact v
 · have v:=input12 ⟨j%32,hr⟩;change ok (384+j%32)=true at v;rw[show 384+j%32=j by omega] at v;exact v
 · have v:=input13 ⟨j%32,hr⟩;change ok (416+j%32)=true at v;rw[show 416+j%32=j by omega] at v;exact v
 · have v:=input14 ⟨j%32,hr⟩;change ok (448+j%32)=true at v;rw[show 448+j%32=j by omega] at v;exact v
 · have v:=input15 ⟨j%32,hr⟩;change ok (480+j%32)=true at v;rw[show 480+j%32=j by omega] at v;exact v
 · have v:=input16 ⟨j%32,hr⟩;change ok (512+j%32)=true at v;rw[show 512+j%32=j by omega] at v;exact v
 · have v:=input17 ⟨j%32,hr⟩;change ok (544+j%32)=true at v;rw[show 544+j%32=j by omega] at v;exact v
 · have v:=input18 ⟨j%32,hr⟩;change ok (576+j%32)=true at v;rw[show 576+j%32=j by omega] at v;exact v
 · have v:=input19 ⟨j%32,hr⟩;change ok (608+j%32)=true at v;rw[show 608+j%32=j by omega] at v;exact v
 · have v:=input20 ⟨j%32,hr⟩;change ok (640+j%32)=true at v;rw[show 640+j%32=j by omega] at v;exact v
 · have v:=input21 ⟨j%32,hr⟩;change ok (672+j%32)=true at v;rw[show 672+j%32=j by omega] at v;exact v
 · have v:=input22 ⟨j%32,hr⟩;change ok (704+j%32)=true at v;rw[show 704+j%32=j by omega] at v;exact v
 · have v:=input23 ⟨j%32,hr⟩;change ok (736+j%32)=true at v;rw[show 736+j%32=j by omega] at v;exact v
 · have v:=input24 ⟨j%32,hr⟩;change ok (768+j%32)=true at v;rw[show 768+j%32=j by omega] at v;exact v
 · have v:=input25 ⟨j%32,hr⟩;change ok (800+j%32)=true at v;rw[show 800+j%32=j by omega] at v;exact v
 · have v:=input26 ⟨j%32,hr⟩;change ok (832+j%32)=true at v;rw[show 832+j%32=j by omega] at v;exact v
 · have v:=input27 ⟨j%32,hr⟩;change ok (864+j%32)=true at v;rw[show 864+j%32=j by omega] at v;exact v
 · have v:=input28 ⟨j%32,hr⟩;change ok (896+j%32)=true at v;rw[show 896+j%32=j by omega] at v;exact v
 · have v:=input29 ⟨j%32,hr⟩;change ok (928+j%32)=true at v;rw[show 928+j%32=j by omega] at v;exact v
 · have v:=input30 ⟨j%32,hr⟩;change ok (960+j%32)=true at v;rw[show 960+j%32=j by omega] at v;exact v
 · have v:=input31 ⟨j%32,hr⟩;change ok (992+j%32)=true at v;rw[show 992+j%32=j by omega] at v;exact v
end SphericalDesigns.Construction.BoxFFT.Polar954FFT
