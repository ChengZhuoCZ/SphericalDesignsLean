import SphericalDesigns.Box954.Tests
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 0
def caps:Array Int:=#[93925,445783,147663887,63318321,8510872,2055724,154248,24706,1394,163,9,2,2,2,2]
def edgeCaps:Array Int:=#[8,0,67,5,76,9,87,14,99,21,114,30,132,41,154]

theorem allCapNonneg:∀i:Fin 15,0≤caps[i.val]! ∧ 0≤edgeCaps[i.val]!:=by decide +kernel
theorem boundaryCap:∀i:Fin 15,∀s:Fin 2,∀j:Fin 2,
 absI (ks[30*(250*j.val)+(1-s.val)*15+i.val]!)≤edgeCaps[i.val]!:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
