import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_1_0:∀i:Fin 25,goodCell 0 1 (0+i.val)=true:=by decide +kernel
theorem zp0_1_25:∀i:Fin 25,goodCell 0 1 (25+i.val)=true:=by decide +kernel
theorem zp0_1_50:∀i:Fin 25,goodCell 0 1 (50+i.val)=true:=by decide +kernel
theorem zp0_1_75:∀i:Fin 25,goodCell 0 1 (75+i.val)=true:=by decide +kernel
theorem zp0_1_100:∀i:Fin 25,goodCell 0 1 (100+i.val)=true:=by decide +kernel
theorem zp0_1_125:∀i:Fin 25,goodCell 0 1 (125+i.val)=true:=by decide +kernel
theorem zp0_1_150:∀i:Fin 25,goodCell 0 1 (150+i.val)=true:=by decide +kernel
theorem zp0_1_175:∀i:Fin 25,goodCell 0 1 (175+i.val)=true:=by decide +kernel
theorem zp0_1_200:∀i:Fin 25,goodCell 0 1 (200+i.val)=true:=by decide +kernel
theorem zp0_1_225:∀i:Fin 25,goodCell 0 1 (225+i.val)=true:=by decide +kernel
theorem zpStart0_1:preAbs 0 1 0=0:=by decide +kernel
theorem zpEnd0_1:∀p:Fin 4,preZone 0 p.val 1 250=zoneAmt 0 p.val 1:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
