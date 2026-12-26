import SphericalDesigns.BoxCenter954.Words
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem cws:∀h:Fin 3,CW[h.val]!<2^(128*505):=by decide +kernel
theorem vws:∀h:Fin 3,∀c:Fin 2,VW[h.val*2+c.val]!<2^(128*505):=by decide +kernel
theorem rws:∀h:Fin 3,∀c:Fin 2,RW[h.val*2+c.val]!<2^(128*1010):=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.CenterWords
