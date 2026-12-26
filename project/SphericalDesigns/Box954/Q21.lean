import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp1_6_0:∀i:Fin 25,goodCell 1 6 (0+i.val)=true:=by decide +kernel
theorem zp1_6_25:∀i:Fin 25,goodCell 1 6 (25+i.val)=true:=by decide +kernel
theorem zp1_6_50:∀i:Fin 25,goodCell 1 6 (50+i.val)=true:=by decide +kernel
theorem zp1_6_75:∀i:Fin 25,goodCell 1 6 (75+i.val)=true:=by decide +kernel
theorem zp1_6_100:∀i:Fin 25,goodCell 1 6 (100+i.val)=true:=by decide +kernel
theorem zp1_6_125:∀i:Fin 25,goodCell 1 6 (125+i.val)=true:=by decide +kernel
theorem zp1_6_150:∀i:Fin 25,goodCell 1 6 (150+i.val)=true:=by decide +kernel
theorem zp1_6_175:∀i:Fin 25,goodCell 1 6 (175+i.val)=true:=by decide +kernel
theorem zp1_6_200:∀i:Fin 25,goodCell 1 6 (200+i.val)=true:=by decide +kernel
theorem zp1_6_225:∀i:Fin 25,goodCell 1 6 (225+i.val)=true:=by decide +kernel
theorem zpStart1_6:preAbs 1 6 0=0:=by decide +kernel
theorem zpEnd1_6:∀p:Fin 4,preZone 1 p.val 6 250=zoneAmt 1 p.val 6:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
