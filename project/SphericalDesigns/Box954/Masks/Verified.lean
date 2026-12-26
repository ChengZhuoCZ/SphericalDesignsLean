import SphericalDesigns.Box954.Masks.G00
import SphericalDesigns.Box954.Masks.G01
import SphericalDesigns.Box954.Masks.G02
import SphericalDesigns.Box954.Masks.G03
import SphericalDesigns.Box954.Masks.G04
import SphericalDesigns.Box954.Masks.G05
import SphericalDesigns.Box954.Masks.G06
import SphericalDesigns.Box954.Masks.G07
import SphericalDesigns.Box954.Masks.G08
import SphericalDesigns.Box954.Masks.G09
import SphericalDesigns.Box954.Masks.G10
import SphericalDesigns.Box954.Masks.G11
import SphericalDesigns.Box954.Masks.G12
import SphericalDesigns.Box954.Masks.G13
import SphericalDesigns.Box954.Masks.G14
import SphericalDesigns.Box954.Masks.G15
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
set_option maxRecDepth 8192
set_option maxHeartbeats 900000
theorem counts : [activeCount 1 16,activeCount 17 16,activeCount 33 16,activeCount 49 16,activeCount 65 16,activeCount 81 16,activeCount 97 16,activeCount 113 16,activeCount 129 16,activeCount 145 16,activeCount 161 16,activeCount 177 16,activeCount 193 16,activeCount 209 16,activeCount 225 16,activeCount 241 16,activeCount 257 16,activeCount 273 16,activeCount 289 16,activeCount 305 16,activeCount 321 16,activeCount 337 16,activeCount 353 16,activeCount 369 16,activeCount 385 16,activeCount 401 16,activeCount 417 16,activeCount 433 16,activeCount 449 16,activeCount 465 16,activeCount 481 16,activeCount 497 16,activeCount 513 16,activeCount 529 16,activeCount 545 16,activeCount 561 16,activeCount 577 16,activeCount 593 16,activeCount 609 16,activeCount 625 16,activeCount 641 16,activeCount 657 16,activeCount 673 16,activeCount 689 16,activeCount 705 16,activeCount 721 16,activeCount 737 16,activeCount 753 16,activeCount 769 16,activeCount 785 16,activeCount 801 16,activeCount 817 16,activeCount 833 16,activeCount 849 16,activeCount 865 16,activeCount 881 16,activeCount 897 16,activeCount 913 16,activeCount 929 16,activeCount 945 9]=[2,3,5,3,6,6,5,4,6,5,6,5,4,6,7,5,6,6,5,6,4,9,5,8,5,6,7,6,7,8,6,5,7,5,9,6,5,6,8,6,7,5,6,9,7,7,5,9,8,8,5,6,8,8,6,7,8,6,7,6]:=by rw[n0,n1,n2,n3,n4,n5,n6,n7,n8,n9,n10,n11,n12,n13,n14,n15,n16,n17,n18,n19,n20,n21,n22,n23,n24,n25,n26,n27,n28,n29,n30,n31,n32,n33,n34,n35,n36,n37,n38,n39,n40,n41,n42,n43,n44,n45,n46,n47,n48,n49,n50,n51,n52,n53,n54,n55,n56,n57,n58,n59]
theorem rawOK(j:Fin 504):accepted j.val:=by
 by_cases h0:j.val<16
 · have e:=nodes0 ⟨j.val-0,by omega⟩; rwa[show 0+(j.val-0)=j.val by omega] at e
 by_cases h1:j.val<32
 · have e:=nodes1 ⟨j.val-16,by omega⟩; rwa[show 16+(j.val-16)=j.val by omega] at e
 by_cases h2:j.val<48
 · have e:=nodes2 ⟨j.val-32,by omega⟩; rwa[show 32+(j.val-32)=j.val by omega] at e
 by_cases h3:j.val<64
 · have e:=nodes3 ⟨j.val-48,by omega⟩; rwa[show 48+(j.val-48)=j.val by omega] at e
 by_cases h4:j.val<80
 · have e:=nodes4 ⟨j.val-64,by omega⟩; rwa[show 64+(j.val-64)=j.val by omega] at e
 by_cases h5:j.val<96
 · have e:=nodes5 ⟨j.val-80,by omega⟩; rwa[show 80+(j.val-80)=j.val by omega] at e
 by_cases h6:j.val<112
 · have e:=nodes6 ⟨j.val-96,by omega⟩; rwa[show 96+(j.val-96)=j.val by omega] at e
 by_cases h7:j.val<128
 · have e:=nodes7 ⟨j.val-112,by omega⟩; rwa[show 112+(j.val-112)=j.val by omega] at e
 by_cases h8:j.val<144
 · have e:=nodes8 ⟨j.val-128,by omega⟩; rwa[show 128+(j.val-128)=j.val by omega] at e
 by_cases h9:j.val<160
 · have e:=nodes9 ⟨j.val-144,by omega⟩; rwa[show 144+(j.val-144)=j.val by omega] at e
 by_cases h10:j.val<176
 · have e:=nodes10 ⟨j.val-160,by omega⟩; rwa[show 160+(j.val-160)=j.val by omega] at e
 by_cases h11:j.val<192
 · have e:=nodes11 ⟨j.val-176,by omega⟩; rwa[show 176+(j.val-176)=j.val by omega] at e
 by_cases h12:j.val<208
 · have e:=nodes12 ⟨j.val-192,by omega⟩; rwa[show 192+(j.val-192)=j.val by omega] at e
 by_cases h13:j.val<224
 · have e:=nodes13 ⟨j.val-208,by omega⟩; rwa[show 208+(j.val-208)=j.val by omega] at e
 by_cases h14:j.val<240
 · have e:=nodes14 ⟨j.val-224,by omega⟩; rwa[show 224+(j.val-224)=j.val by omega] at e
 by_cases h15:j.val<256
 · have e:=nodes15 ⟨j.val-240,by omega⟩; rwa[show 240+(j.val-240)=j.val by omega] at e
 by_cases h16:j.val<272
 · have e:=nodes16 ⟨j.val-256,by omega⟩; rwa[show 256+(j.val-256)=j.val by omega] at e
 by_cases h17:j.val<288
 · have e:=nodes17 ⟨j.val-272,by omega⟩; rwa[show 272+(j.val-272)=j.val by omega] at e
 by_cases h18:j.val<304
 · have e:=nodes18 ⟨j.val-288,by omega⟩; rwa[show 288+(j.val-288)=j.val by omega] at e
 by_cases h19:j.val<320
 · have e:=nodes19 ⟨j.val-304,by omega⟩; rwa[show 304+(j.val-304)=j.val by omega] at e
 by_cases h20:j.val<336
 · have e:=nodes20 ⟨j.val-320,by omega⟩; rwa[show 320+(j.val-320)=j.val by omega] at e
 by_cases h21:j.val<352
 · have e:=nodes21 ⟨j.val-336,by omega⟩; rwa[show 336+(j.val-336)=j.val by omega] at e
 by_cases h22:j.val<368
 · have e:=nodes22 ⟨j.val-352,by omega⟩; rwa[show 352+(j.val-352)=j.val by omega] at e
 by_cases h23:j.val<384
 · have e:=nodes23 ⟨j.val-368,by omega⟩; rwa[show 368+(j.val-368)=j.val by omega] at e
 by_cases h24:j.val<400
 · have e:=nodes24 ⟨j.val-384,by omega⟩; rwa[show 384+(j.val-384)=j.val by omega] at e
 by_cases h25:j.val<416
 · have e:=nodes25 ⟨j.val-400,by omega⟩; rwa[show 400+(j.val-400)=j.val by omega] at e
 by_cases h26:j.val<432
 · have e:=nodes26 ⟨j.val-416,by omega⟩; rwa[show 416+(j.val-416)=j.val by omega] at e
 by_cases h27:j.val<448
 · have e:=nodes27 ⟨j.val-432,by omega⟩; rwa[show 432+(j.val-432)=j.val by omega] at e
 by_cases h28:j.val<464
 · have e:=nodes28 ⟨j.val-448,by omega⟩; rwa[show 448+(j.val-448)=j.val by omega] at e
 by_cases h29:j.val<480
 · have e:=nodes29 ⟨j.val-464,by omega⟩; rwa[show 464+(j.val-464)=j.val by omega] at e
 by_cases h30:j.val<496
 · have e:=nodes30 ⟨j.val-480,by omega⟩; rwa[show 480+(j.val-480)=j.val by omega] at e
 have e:=nodes31 ⟨j.val-496,by omega⟩; rwa[show 496+(j.val-496)=j.val by omega] at e

end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.Initial
