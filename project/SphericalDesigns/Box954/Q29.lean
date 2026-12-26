import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp1_14_0:∀i:Fin 25,goodCell 1 14 (0+i.val)=true:=by decide +kernel
theorem zp1_14_25:∀i:Fin 25,goodCell 1 14 (25+i.val)=true:=by decide +kernel
theorem zp1_14_50:∀i:Fin 25,goodCell 1 14 (50+i.val)=true:=by decide +kernel
theorem zp1_14_75:∀i:Fin 25,goodCell 1 14 (75+i.val)=true:=by decide +kernel
theorem zp1_14_100:∀i:Fin 25,goodCell 1 14 (100+i.val)=true:=by decide +kernel
theorem zp1_14_125:∀i:Fin 25,goodCell 1 14 (125+i.val)=true:=by decide +kernel
theorem zp1_14_150:∀i:Fin 25,goodCell 1 14 (150+i.val)=true:=by decide +kernel
theorem zp1_14_175:∀i:Fin 25,goodCell 1 14 (175+i.val)=true:=by decide +kernel
theorem zp1_14_200:∀i:Fin 25,goodCell 1 14 (200+i.val)=true:=by decide +kernel
theorem zp1_14_225:∀i:Fin 25,goodCell 1 14 (225+i.val)=true:=by decide +kernel
theorem zpStart1_14:preAbs 1 14 0=0:=by decide +kernel
theorem zpEnd1_14:∀p:Fin 4,preZone 1 p.val 14 250=zoneAmt 1 p.val 14:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
