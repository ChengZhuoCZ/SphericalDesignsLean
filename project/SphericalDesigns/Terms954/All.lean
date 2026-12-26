import SphericalDesigns.Terms954.H00
import SphericalDesigns.Terms954.H01
import SphericalDesigns.Terms954.H02
import SphericalDesigns.Terms954.H03
import SphericalDesigns.Terms954.H04
import SphericalDesigns.Terms954.H05
import SphericalDesigns.Terms954.H06
import SphericalDesigns.Terms954.H07
import SphericalDesigns.Terms954.H08
import SphericalDesigns.Terms954.H09
import SphericalDesigns.Terms954.H10
import SphericalDesigns.Terms954.H11
import SphericalDesigns.Terms954.H12
import SphericalDesigns.Terms954.H13
import SphericalDesigns.Terms954.H14
import SphericalDesigns.Terms954.H15
import SphericalDesigns.Terms954.H16
import SphericalDesigns.Terms954.H17
import SphericalDesigns.Terms954.H18
import SphericalDesigns.Terms954.H19
import SphericalDesigns.Terms954.H20
import SphericalDesigns.Terms954.H21
import SphericalDesigns.Terms954.H22
import SphericalDesigns.Terms954.H23
import SphericalDesigns.Terms954.H24
import SphericalDesigns.Terms954.H25
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
open BoxFFT
def aggregate (j:Fin 251)(s:Bool)(n:Fin 15):ℤ×ℤ:=match j.val/10 with
|0=>v0 (j.val%10) s n
|1=>v1 (j.val%10) s n
|2=>v2 (j.val%10) s n
|3=>v3 (j.val%10) s n
|4=>v4 (j.val%10) s n
|5=>v5 (j.val%10) s n
|6=>v6 (j.val%10) s n
|7=>v7 (j.val%10) s n
|8=>v8 (j.val%10) s n
|9=>v9 (j.val%10) s n
|10=>v10 (j.val%10) s n
|11=>v11 (j.val%10) s n
|12=>v12 (j.val%10) s n
|13=>v13 (j.val%10) s n
|14=>v14 (j.val%10) s n
|15=>v15 (j.val%10) s n
|16=>v16 (j.val%10) s n
|17=>v17 (j.val%10) s n
|18=>v18 (j.val%10) s n
|19=>v19 (j.val%10) s n
|20=>v20 (j.val%10) s n
|21=>v21 (j.val%10) s n
|22=>v22 (j.val%10) s n
|23=>v23 (j.val%10) s n
|24=>v24 (j.val%10) s n
|25=>v25 (j.val%10) s n
|_=>(0,0)
theorem all_real (j:Fin 251)(s:Bool)(n:Fin 15):‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤2/10^12:=by
 have jp:=j.isLt
 have hq:j.val/10≤25:=by omega
 have frac:(j.val:ℤ)=10*((j.val/10:ℕ):ℤ)+(j.val%10:ℕ):=by omega
 generalize he : j.val/10 = q at hq
 interval_cases q
 · have eq:j.val/10=0:=he
   have r:j.val%10<10:=by omega
   have ev:=e0 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (0:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=1:=he
   have r:j.val%10<10:=by omega
   have ev:=e1 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (10:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=2:=he
   have r:j.val%10<10:=by omega
   have ev:=e2 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (20:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=3:=he
   have r:j.val%10<10:=by omega
   have ev:=e3 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (30:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=4:=he
   have r:j.val%10<10:=by omega
   have ev:=e4 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (40:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=5:=he
   have r:j.val%10<10:=by omega
   have ev:=e5 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (50:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=6:=he
   have r:j.val%10<10:=by omega
   have ev:=e6 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (60:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=7:=he
   have r:j.val%10<10:=by omega
   have ev:=e7 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (70:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=8:=he
   have r:j.val%10<10:=by omega
   have ev:=e8 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (80:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=9:=he
   have r:j.val%10<10:=by omega
   have ev:=e9 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (90:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=10:=he
   have r:j.val%10<10:=by omega
   have ev:=e10 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (100:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=11:=he
   have r:j.val%10<10:=by omega
   have ev:=e11 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (110:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=12:=he
   have r:j.val%10<10:=by omega
   have ev:=e12 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (120:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=13:=he
   have r:j.val%10<10:=by omega
   have ev:=e13 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (130:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=14:=he
   have r:j.val%10<10:=by omega
   have ev:=e14 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (140:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=15:=he
   have r:j.val%10<10:=by omega
   have ev:=e15 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (150:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=16:=he
   have r:j.val%10<10:=by omega
   have ev:=e16 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (160:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=17:=he
   have r:j.val%10<10:=by omega
   have ev:=e17 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (170:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=18:=he
   have r:j.val%10<10:=by omega
   have ev:=e18 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (180:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=19:=he
   have r:j.val%10<10:=by omega
   have ev:=e19 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (190:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=20:=he
   have r:j.val%10<10:=by omega
   have ev:=e20 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (200:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=21:=he
   have r:j.val%10<10:=by omega
   have ev:=e21 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (210:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=22:=he
   have r:j.val%10<10:=by omega
   have ev:=e22 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (220:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=23:=he
   have r:j.val%10<10:=by omega
   have ev:=e23 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (230:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=24:=he
   have r:j.val%10<10:=by omega
   have ev:=e24 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (240:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
 · have eq:j.val/10=25:=he
   have r:j.val%10<1:=by omega
   have ev:=e25 ⟨j.val%10,r⟩ s n
   change ‖Operator.physCoeff (termF s n.val 4) ((j.val:ℤ)-125)-number (aggregate j s n)‖≤_
   simpa only[aggregate,eq,show (250:ℤ)+(j.val%10:ℕ)=(j.val:ℤ) by omega] using ev
#print axioms all_real
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Wide.Terms954
