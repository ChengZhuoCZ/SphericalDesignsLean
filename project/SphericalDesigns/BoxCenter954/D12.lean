import SphericalDesigns.BoxCenter954.Words
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem kernelDict12:∀t:Fin 32,∀h:Fin 3,let i:=384+t.val
 valAt CW[h.val]! i=cdata h.val i ∧ (cdata h.val i).natAbs≤2^50:=by decide +kernel
theorem vectorDict12:∀t:Fin 32,∀h:Fin 3,∀c:Fin 2,let i:=384+t.val
 valAt VW[h.val*2+c.val]! i=extData h.val c.val i ∧ (extData h.val c.val i).natAbs≤2^50:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
