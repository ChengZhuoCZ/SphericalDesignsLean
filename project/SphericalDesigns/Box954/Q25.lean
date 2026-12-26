import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp1_10_0:∀i:Fin 25,goodCell 1 10 (0+i.val)=true:=by decide +kernel
theorem zp1_10_25:∀i:Fin 25,goodCell 1 10 (25+i.val)=true:=by decide +kernel
theorem zp1_10_50:∀i:Fin 25,goodCell 1 10 (50+i.val)=true:=by decide +kernel
theorem zp1_10_75:∀i:Fin 25,goodCell 1 10 (75+i.val)=true:=by decide +kernel
theorem zp1_10_100:∀i:Fin 25,goodCell 1 10 (100+i.val)=true:=by decide +kernel
theorem zp1_10_125:∀i:Fin 25,goodCell 1 10 (125+i.val)=true:=by decide +kernel
theorem zp1_10_150:∀i:Fin 25,goodCell 1 10 (150+i.val)=true:=by decide +kernel
theorem zp1_10_175:∀i:Fin 25,goodCell 1 10 (175+i.val)=true:=by decide +kernel
theorem zp1_10_200:∀i:Fin 25,goodCell 1 10 (200+i.val)=true:=by decide +kernel
theorem zp1_10_225:∀i:Fin 25,goodCell 1 10 (225+i.val)=true:=by decide +kernel
theorem zpStart1_10:preAbs 1 10 0=0:=by decide +kernel
theorem zpEnd1_10:∀p:Fin 4,preZone 1 p.val 10 250=zoneAmt 1 p.val 10:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
