import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_13_0:∀i:Fin 25,goodCell 0 13 (0+i.val)=true:=by decide +kernel
theorem zp0_13_25:∀i:Fin 25,goodCell 0 13 (25+i.val)=true:=by decide +kernel
theorem zp0_13_50:∀i:Fin 25,goodCell 0 13 (50+i.val)=true:=by decide +kernel
theorem zp0_13_75:∀i:Fin 25,goodCell 0 13 (75+i.val)=true:=by decide +kernel
theorem zp0_13_100:∀i:Fin 25,goodCell 0 13 (100+i.val)=true:=by decide +kernel
theorem zp0_13_125:∀i:Fin 25,goodCell 0 13 (125+i.val)=true:=by decide +kernel
theorem zp0_13_150:∀i:Fin 25,goodCell 0 13 (150+i.val)=true:=by decide +kernel
theorem zp0_13_175:∀i:Fin 25,goodCell 0 13 (175+i.val)=true:=by decide +kernel
theorem zp0_13_200:∀i:Fin 25,goodCell 0 13 (200+i.val)=true:=by decide +kernel
theorem zp0_13_225:∀i:Fin 25,goodCell 0 13 (225+i.val)=true:=by decide +kernel
theorem zpStart0_13:preAbs 0 13 0=0:=by decide +kernel
theorem zpEnd0_13:∀p:Fin 4,preZone 0 p.val 13 250=zoneAmt 0 p.val 13:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
