import SphericalDesigns.Box954.Near.Input
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
set_option maxRecDepth 65536
set_option maxHeartbeats 0
theorem near_reflection:∀j:Fin 183,cells[503-j.val]! = cells[j.val]!:=by decide +kernel
theorem sameCell(c d:Nat)(μ:Int)(z:Array Nat){j:Nat}(h:j<183):
 nearCell c d μ z true j=nearCell c d μ z false j:=by
 let f:=fun (v:Triple)=>(List.range 15).foldl (fun a n=>addCell (termQ c d μ z j n) v n a) {}
 exact congrArg f (near_reflection ⟨j,h⟩)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.NearPartial
