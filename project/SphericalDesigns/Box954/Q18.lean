import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp1_3_0:∀i:Fin 25,goodCell 1 3 (0+i.val)=true:=by decide +kernel
theorem zp1_3_25:∀i:Fin 25,goodCell 1 3 (25+i.val)=true:=by decide +kernel
theorem zp1_3_50:∀i:Fin 25,goodCell 1 3 (50+i.val)=true:=by decide +kernel
theorem zp1_3_75:∀i:Fin 25,goodCell 1 3 (75+i.val)=true:=by decide +kernel
theorem zp1_3_100:∀i:Fin 25,goodCell 1 3 (100+i.val)=true:=by decide +kernel
theorem zp1_3_125:∀i:Fin 25,goodCell 1 3 (125+i.val)=true:=by decide +kernel
theorem zp1_3_150:∀i:Fin 25,goodCell 1 3 (150+i.val)=true:=by decide +kernel
theorem zp1_3_175:∀i:Fin 25,goodCell 1 3 (175+i.val)=true:=by decide +kernel
theorem zp1_3_200:∀i:Fin 25,goodCell 1 3 (200+i.val)=true:=by decide +kernel
theorem zp1_3_225:∀i:Fin 25,goodCell 1 3 (225+i.val)=true:=by decide +kernel
theorem zpStart1_3:preAbs 1 3 0=0:=by decide +kernel
theorem zpEnd1_3:∀p:Fin 4,preZone 1 p.val 3 250=zoneAmt 1 p.val 3:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
