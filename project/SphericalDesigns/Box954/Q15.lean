import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp1_0_0:∀i:Fin 25,goodCell 1 0 (0+i.val)=true:=by decide +kernel
theorem zp1_0_25:∀i:Fin 25,goodCell 1 0 (25+i.val)=true:=by decide +kernel
theorem zp1_0_50:∀i:Fin 25,goodCell 1 0 (50+i.val)=true:=by decide +kernel
theorem zp1_0_75:∀i:Fin 25,goodCell 1 0 (75+i.val)=true:=by decide +kernel
theorem zp1_0_100:∀i:Fin 25,goodCell 1 0 (100+i.val)=true:=by decide +kernel
theorem zp1_0_125:∀i:Fin 25,goodCell 1 0 (125+i.val)=true:=by decide +kernel
theorem zp1_0_150:∀i:Fin 25,goodCell 1 0 (150+i.val)=true:=by decide +kernel
theorem zp1_0_175:∀i:Fin 25,goodCell 1 0 (175+i.val)=true:=by decide +kernel
theorem zp1_0_200:∀i:Fin 25,goodCell 1 0 (200+i.val)=true:=by decide +kernel
theorem zp1_0_225:∀i:Fin 25,goodCell 1 0 (225+i.val)=true:=by decide +kernel
theorem zpStart1_0:preAbs 1 0 0=0:=by decide +kernel
theorem zpEnd1_0:∀p:Fin 4,preZone 1 p.val 0 250=zoneAmt 1 p.val 0:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
