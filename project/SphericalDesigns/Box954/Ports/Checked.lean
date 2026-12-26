import SphericalDesigns.Box954.Ports.P00
import SphericalDesigns.Box954.Ports.P01
import SphericalDesigns.Box954.Ports.P02
import SphericalDesigns.Box954.Ports.P03
import SphericalDesigns.Box954.Ports.P04
import SphericalDesigns.Box954.Ports.P05
import SphericalDesigns.Box954.Ports.P06
import SphericalDesigns.Box954.Ports.P07
import SphericalDesigns.Box954.Ports.P08
import SphericalDesigns.Box954.Ports.P09
import SphericalDesigns.Box954.Ports.P10
import SphericalDesigns.Box954.Ports.P11
import SphericalDesigns.Box954.Ports.P12
import SphericalDesigns.Box954.Ports.P13
import SphericalDesigns.Box954.Ports.P14
import SphericalDesigns.Box954.Ports.P15
import SphericalDesigns.Box954.Ports.P16
import SphericalDesigns.Box954.Ports.P17
import SphericalDesigns.Box954.Ports.P18
import SphericalDesigns.Box954.Ports.P19
import SphericalDesigns.Box954.Ports.P20
import SphericalDesigns.Box954.Ports.P21
import SphericalDesigns.Box954.Ports.P22
import SphericalDesigns.Box954.Ports.P23
import SphericalDesigns.Box954.Ports.HalfZero
import SphericalDesigns.Box954.Ports.H1
import SphericalDesigns.Box954.Ports.H2
import SphericalDesigns.Box954.Ports.H3
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem crop_orders (u:Fin 24)(n:Fin 15) : ineqCap u.val n.val:=by
 by_cases h0:u.val=0
 · rw[h0];simpa only[Nat.zero_add] using P00_orders n
 by_cases h1:u.val=1
 · rw[h1];simpa only[Nat.zero_add] using P01_orders n
 by_cases h2:u.val=2
 · rw[h2];simpa only[Nat.zero_add] using P02_orders n
 by_cases h3:u.val=3
 · rw[h3];simpa only[Nat.zero_add] using P03_orders n
 by_cases h4:u.val=4
 · rw[h4];simpa only[Nat.zero_add] using P04_orders n
 by_cases h5:u.val=5
 · rw[h5];simpa only[Nat.zero_add] using P05_orders n
 by_cases h6:u.val=6
 · rw[h6];simpa only[Nat.zero_add] using P06_orders n
 by_cases h7:u.val=7
 · rw[h7];simpa only[Nat.zero_add] using P07_orders n
 by_cases h8:u.val=8
 · rw[h8];simpa only[Nat.zero_add] using P08_orders n
 by_cases h9:u.val=9
 · rw[h9];simpa only[Nat.zero_add] using P09_orders n
 by_cases h10:u.val=10
 · rw[h10];simpa only[Nat.zero_add] using P10_orders n
 by_cases h11:u.val=11
 · rw[h11];simpa only[Nat.zero_add] using P11_orders n
 by_cases h12:u.val=12
 · rw[h12];simpa only[Nat.zero_add] using P12_orders n
 by_cases h13:u.val=13
 · rw[h13];simpa only[Nat.zero_add] using P13_orders n
 by_cases h14:u.val=14
 · rw[h14];simpa only[Nat.zero_add] using P14_orders n
 by_cases h15:u.val=15
 · rw[h15];simpa only[Nat.zero_add] using P15_orders n
 by_cases h16:u.val=16
 · rw[h16];simpa only[Nat.zero_add] using P16_orders n
 by_cases h17:u.val=17
 · rw[h17];simpa only[Nat.zero_add] using P17_orders n
 by_cases h18:u.val=18
 · rw[h18];simpa only[Nat.zero_add] using P18_orders n
 by_cases h19:u.val=19
 · rw[h19];simpa only[Nat.zero_add] using P19_orders n
 by_cases h20:u.val=20
 · rw[h20];simpa only[Nat.zero_add] using P20_orders n
 by_cases h21:u.val=21
 · rw[h21];simpa only[Nat.zero_add] using P21_orders n
 by_cases h22:u.val=22
 · rw[h22];simpa only[Nat.zero_add] using P22_orders n
 by_cases h23:u.val=23
 · rw[h23];simpa only[Nat.zero_add] using P23_orders n
 omega
theorem coarse_orders (u:Fin 4)(n:Fin 15) : ineqHalf u.val n.val:=by
 by_cases h0:u.val=0
 · rw[h0];simpa only[Nat.zero_add] using HalfZero_orders n
 by_cases h1:u.val=1
 · rw[h1];simpa only[Nat.zero_add] using H1_orders n
 by_cases h2:u.val=2
 · rw[h2];simpa only[Nat.zero_add] using H2_orders n
 by_cases h3:u.val=3
 · rw[h3];simpa only[Nat.zero_add] using H3_orders n
 omega
def chargeW(w:Array Int)(u:Nat):Rat:=(((List.range 15).map (fun n=>w[u*15+n]!)).sum:Rat)/(dex*srcs)
theorem up_words (u:Fin 24):up 1 (dest u.val)=chargeW capsW u.val:=by
 unfold up chargeW
 apply congrArg (fun w:List Int=>(w.sum:Rat)/(dex*srcs))
 apply List.map_congr_left;intro n hn
 exact crop_orders u ⟨n,List.mem_range.mp hn⟩
theorem half_words (u:Fin 4):halfCharge (u.val/2) (decide (u.val%2=1))=chargeW halfW u.val:=by
 unfold halfCharge chargeW
 apply congrArg (fun w:List Int=>(w.sum:Rat)/(dex*srcs))
 apply List.map_congr_left;intro n hn
 exact coarse_orders u ⟨n,List.mem_range.mp hn⟩
theorem cropped_cases(u:Fin 22):up 1 (edge u.val)+ep<ext:=by
 have t:=up_words (⟨u.val,by omega⟩:Fin 24)
 rw[show dest u.val=edge u.val by simp only[dest,if_pos u.isLt]] at t
 rw[t];exact (show ∀i:Fin 22,chargeW capsW i.val+ep<ext from by decide +kernel) u
theorem polar_cases(s:Bool):up 1 (slotY s)<385/1000:=by
 cases s
 · have t:up 1 (dest 22)=chargeW capsW 22:=up_words ⟨22,by decide⟩
   rw[show slotY false=dest 22 by decide,t];decide +kernel
 · have t:up 1 (dest 23)=chargeW capsW 23:=up_words ⟨23,by decide⟩
   rw[show slotY true=dest 23 by decide,t];decide +kernel
theorem outer_cases(c:Fin 2)(s:Bool):halfCharge c.val s+ep<ext:=by
 let k:Fin 4:=⟨2*c.val+(if s then 1 else 0),by cases s <;>simp <;>omega⟩
 have a:k.val/2=c.val:=by dsimp[k];cases s <;>simp <;>omega
 have b:decide (k.val%2=1)=s:=by dsimp[k];cases s <;>simp <;>omega
 have t:=half_words k;rw[a,b] at t;rw[t]
 exact (show ∀i:Fin 4,chargeW halfW i.val+ep<ext from by decide +kernel) k
#print axioms cropped_cases
#print axioms polar_cases
#print axioms outer_cases
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
