import SphericalDesigns.Box954.Guard.B00
import SphericalDesigns.Box954.Guard.B01
import SphericalDesigns.Box954.Guard.B02
import SphericalDesigns.Box954.Guard.B03
import SphericalDesigns.Box954.Guard.B04
import SphericalDesigns.Box954.Guard.B05
import SphericalDesigns.Box954.Guard.B06
import SphericalDesigns.Box954.Guard.B07
import SphericalDesigns.Box954.Guard.B08
import SphericalDesigns.Box954.Guard.B09
import SphericalDesigns.Box954.Guard.B10
import SphericalDesigns.Box954.Guard.B11
import SphericalDesigns.Box954.Guard.B12
import SphericalDesigns.Box954.Guard.B13
import SphericalDesigns.Box954.Guard.B14
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
theorem checked(r:Fin 116):∃a:FastDual.RawRow,Safe r.val a:=by
 by_cases h0:r.val<8
 · let i:Fin 8:=⟨r.val-0,by omega⟩;have eq:r.val=0+i.val:=by dsimp[i];omega
   rw[eq];exact batch0 i
 by_cases h1:r.val<16
 · let i:Fin 8:=⟨r.val-8,by omega⟩;have eq:r.val=8+i.val:=by dsimp[i];omega
   rw[eq];exact batch1 i
 by_cases h2:r.val<24
 · let i:Fin 8:=⟨r.val-16,by omega⟩;have eq:r.val=16+i.val:=by dsimp[i];omega
   rw[eq];exact batch2 i
 by_cases h3:r.val<32
 · let i:Fin 8:=⟨r.val-24,by omega⟩;have eq:r.val=24+i.val:=by dsimp[i];omega
   rw[eq];exact batch3 i
 by_cases h4:r.val<40
 · let i:Fin 8:=⟨r.val-32,by omega⟩;have eq:r.val=32+i.val:=by dsimp[i];omega
   rw[eq];exact batch4 i
 by_cases h5:r.val<48
 · let i:Fin 8:=⟨r.val-40,by omega⟩;have eq:r.val=40+i.val:=by dsimp[i];omega
   rw[eq];exact batch5 i
 by_cases h6:r.val<56
 · let i:Fin 8:=⟨r.val-48,by omega⟩;have eq:r.val=48+i.val:=by dsimp[i];omega
   rw[eq];exact batch6 i
 by_cases h7:r.val<64
 · let i:Fin 8:=⟨r.val-56,by omega⟩;have eq:r.val=56+i.val:=by dsimp[i];omega
   rw[eq];exact batch7 i
 by_cases h8:r.val<72
 · let i:Fin 8:=⟨r.val-64,by omega⟩;have eq:r.val=64+i.val:=by dsimp[i];omega
   rw[eq];exact batch8 i
 by_cases h9:r.val<80
 · let i:Fin 8:=⟨r.val-72,by omega⟩;have eq:r.val=72+i.val:=by dsimp[i];omega
   rw[eq];exact batch9 i
 by_cases h10:r.val<88
 · let i:Fin 8:=⟨r.val-80,by omega⟩;have eq:r.val=80+i.val:=by dsimp[i];omega
   rw[eq];exact batch10 i
 by_cases h11:r.val<96
 · let i:Fin 8:=⟨r.val-88,by omega⟩;have eq:r.val=88+i.val:=by dsimp[i];omega
   rw[eq];exact batch11 i
 by_cases h12:r.val<104
 · let i:Fin 8:=⟨r.val-96,by omega⟩;have eq:r.val=96+i.val:=by dsimp[i];omega
   rw[eq];exact batch12 i
 by_cases h13:r.val<112
 · let i:Fin 8:=⟨r.val-104,by omega⟩;have eq:r.val=104+i.val:=by dsimp[i];omega
   rw[eq];exact batch13 i
 let i:Fin 4:=⟨r.val-112,by omega⟩;have eq:r.val=112+i.val:=by dsimp[i];omega
 rw[eq];exact batch14 i
#print axioms checked
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.GuardTable
