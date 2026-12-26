import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp1_9_0:∀i:Fin 25,goodCell 1 9 (0+i.val)=true:=by decide +kernel
theorem zp1_9_25:∀i:Fin 25,goodCell 1 9 (25+i.val)=true:=by decide +kernel
theorem zp1_9_50:∀i:Fin 25,goodCell 1 9 (50+i.val)=true:=by decide +kernel
theorem zp1_9_75:∀i:Fin 25,goodCell 1 9 (75+i.val)=true:=by decide +kernel
theorem zp1_9_100:∀i:Fin 25,goodCell 1 9 (100+i.val)=true:=by decide +kernel
theorem zp1_9_125:∀i:Fin 25,goodCell 1 9 (125+i.val)=true:=by decide +kernel
theorem zp1_9_150:∀i:Fin 25,goodCell 1 9 (150+i.val)=true:=by decide +kernel
theorem zp1_9_175:∀i:Fin 25,goodCell 1 9 (175+i.val)=true:=by decide +kernel
theorem zp1_9_200:∀i:Fin 25,goodCell 1 9 (200+i.val)=true:=by decide +kernel
theorem zp1_9_225:∀i:Fin 25,goodCell 1 9 (225+i.val)=true:=by decide +kernel
theorem zpStart1_9:preAbs 1 9 0=0:=by decide +kernel
theorem zpEnd1_9:∀p:Fin 4,preZone 1 p.val 9 250=zoneAmt 1 p.val 9:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
