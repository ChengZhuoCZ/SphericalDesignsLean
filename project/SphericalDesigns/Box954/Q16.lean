import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp1_1_0:∀i:Fin 25,goodCell 1 1 (0+i.val)=true:=by decide +kernel
theorem zp1_1_25:∀i:Fin 25,goodCell 1 1 (25+i.val)=true:=by decide +kernel
theorem zp1_1_50:∀i:Fin 25,goodCell 1 1 (50+i.val)=true:=by decide +kernel
theorem zp1_1_75:∀i:Fin 25,goodCell 1 1 (75+i.val)=true:=by decide +kernel
theorem zp1_1_100:∀i:Fin 25,goodCell 1 1 (100+i.val)=true:=by decide +kernel
theorem zp1_1_125:∀i:Fin 25,goodCell 1 1 (125+i.val)=true:=by decide +kernel
theorem zp1_1_150:∀i:Fin 25,goodCell 1 1 (150+i.val)=true:=by decide +kernel
theorem zp1_1_175:∀i:Fin 25,goodCell 1 1 (175+i.val)=true:=by decide +kernel
theorem zp1_1_200:∀i:Fin 25,goodCell 1 1 (200+i.val)=true:=by decide +kernel
theorem zp1_1_225:∀i:Fin 25,goodCell 1 1 (225+i.val)=true:=by decide +kernel
theorem zpStart1_1:preAbs 1 1 0=0:=by decide +kernel
theorem zpEnd1_1:∀p:Fin 4,preZone 1 p.val 1 250=zoneAmt 1 p.val 1:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
