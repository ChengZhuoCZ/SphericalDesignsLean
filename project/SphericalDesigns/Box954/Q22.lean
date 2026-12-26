import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp1_7_0:∀i:Fin 25,goodCell 1 7 (0+i.val)=true:=by decide +kernel
theorem zp1_7_25:∀i:Fin 25,goodCell 1 7 (25+i.val)=true:=by decide +kernel
theorem zp1_7_50:∀i:Fin 25,goodCell 1 7 (50+i.val)=true:=by decide +kernel
theorem zp1_7_75:∀i:Fin 25,goodCell 1 7 (75+i.val)=true:=by decide +kernel
theorem zp1_7_100:∀i:Fin 25,goodCell 1 7 (100+i.val)=true:=by decide +kernel
theorem zp1_7_125:∀i:Fin 25,goodCell 1 7 (125+i.val)=true:=by decide +kernel
theorem zp1_7_150:∀i:Fin 25,goodCell 1 7 (150+i.val)=true:=by decide +kernel
theorem zp1_7_175:∀i:Fin 25,goodCell 1 7 (175+i.val)=true:=by decide +kernel
theorem zp1_7_200:∀i:Fin 25,goodCell 1 7 (200+i.val)=true:=by decide +kernel
theorem zp1_7_225:∀i:Fin 25,goodCell 1 7 (225+i.val)=true:=by decide +kernel
theorem zpStart1_7:preAbs 1 7 0=0:=by decide +kernel
theorem zpEnd1_7:∀p:Fin 4,preZone 1 p.val 7 250=zoneAmt 1 p.val 7:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
