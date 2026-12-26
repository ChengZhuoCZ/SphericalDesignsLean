import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp1_12_0:∀i:Fin 25,goodCell 1 12 (0+i.val)=true:=by decide +kernel
theorem zp1_12_25:∀i:Fin 25,goodCell 1 12 (25+i.val)=true:=by decide +kernel
theorem zp1_12_50:∀i:Fin 25,goodCell 1 12 (50+i.val)=true:=by decide +kernel
theorem zp1_12_75:∀i:Fin 25,goodCell 1 12 (75+i.val)=true:=by decide +kernel
theorem zp1_12_100:∀i:Fin 25,goodCell 1 12 (100+i.val)=true:=by decide +kernel
theorem zp1_12_125:∀i:Fin 25,goodCell 1 12 (125+i.val)=true:=by decide +kernel
theorem zp1_12_150:∀i:Fin 25,goodCell 1 12 (150+i.val)=true:=by decide +kernel
theorem zp1_12_175:∀i:Fin 25,goodCell 1 12 (175+i.val)=true:=by decide +kernel
theorem zp1_12_200:∀i:Fin 25,goodCell 1 12 (200+i.val)=true:=by decide +kernel
theorem zp1_12_225:∀i:Fin 25,goodCell 1 12 (225+i.val)=true:=by decide +kernel
theorem zpStart1_12:preAbs 1 12 0=0:=by decide +kernel
theorem zpEnd1_12:∀p:Fin 4,preZone 1 p.val 12 250=zoneAmt 1 p.val 12:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
