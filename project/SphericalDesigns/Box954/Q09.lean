import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_9_0:∀i:Fin 25,goodCell 0 9 (0+i.val)=true:=by decide +kernel
theorem zp0_9_25:∀i:Fin 25,goodCell 0 9 (25+i.val)=true:=by decide +kernel
theorem zp0_9_50:∀i:Fin 25,goodCell 0 9 (50+i.val)=true:=by decide +kernel
theorem zp0_9_75:∀i:Fin 25,goodCell 0 9 (75+i.val)=true:=by decide +kernel
theorem zp0_9_100:∀i:Fin 25,goodCell 0 9 (100+i.val)=true:=by decide +kernel
theorem zp0_9_125:∀i:Fin 25,goodCell 0 9 (125+i.val)=true:=by decide +kernel
theorem zp0_9_150:∀i:Fin 25,goodCell 0 9 (150+i.val)=true:=by decide +kernel
theorem zp0_9_175:∀i:Fin 25,goodCell 0 9 (175+i.val)=true:=by decide +kernel
theorem zp0_9_200:∀i:Fin 25,goodCell 0 9 (200+i.val)=true:=by decide +kernel
theorem zp0_9_225:∀i:Fin 25,goodCell 0 9 (225+i.val)=true:=by decide +kernel
theorem zpStart0_9:preAbs 0 9 0=0:=by decide +kernel
theorem zpEnd0_9:∀p:Fin 4,preZone 0 p.val 9 250=zoneAmt 0 p.val 9:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
