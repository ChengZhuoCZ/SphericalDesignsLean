import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp1_13_0:∀i:Fin 25,goodCell 1 13 (0+i.val)=true:=by decide +kernel
theorem zp1_13_25:∀i:Fin 25,goodCell 1 13 (25+i.val)=true:=by decide +kernel
theorem zp1_13_50:∀i:Fin 25,goodCell 1 13 (50+i.val)=true:=by decide +kernel
theorem zp1_13_75:∀i:Fin 25,goodCell 1 13 (75+i.val)=true:=by decide +kernel
theorem zp1_13_100:∀i:Fin 25,goodCell 1 13 (100+i.val)=true:=by decide +kernel
theorem zp1_13_125:∀i:Fin 25,goodCell 1 13 (125+i.val)=true:=by decide +kernel
theorem zp1_13_150:∀i:Fin 25,goodCell 1 13 (150+i.val)=true:=by decide +kernel
theorem zp1_13_175:∀i:Fin 25,goodCell 1 13 (175+i.val)=true:=by decide +kernel
theorem zp1_13_200:∀i:Fin 25,goodCell 1 13 (200+i.val)=true:=by decide +kernel
theorem zp1_13_225:∀i:Fin 25,goodCell 1 13 (225+i.val)=true:=by decide +kernel
theorem zpStart1_13:preAbs 1 13 0=0:=by decide +kernel
theorem zpEnd1_13:∀p:Fin 4,preZone 1 p.val 13 250=zoneAmt 1 p.val 13:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
