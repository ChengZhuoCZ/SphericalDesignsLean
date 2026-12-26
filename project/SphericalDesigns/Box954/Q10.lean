import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_10_0:∀i:Fin 25,goodCell 0 10 (0+i.val)=true:=by decide +kernel
theorem zp0_10_25:∀i:Fin 25,goodCell 0 10 (25+i.val)=true:=by decide +kernel
theorem zp0_10_50:∀i:Fin 25,goodCell 0 10 (50+i.val)=true:=by decide +kernel
theorem zp0_10_75:∀i:Fin 25,goodCell 0 10 (75+i.val)=true:=by decide +kernel
theorem zp0_10_100:∀i:Fin 25,goodCell 0 10 (100+i.val)=true:=by decide +kernel
theorem zp0_10_125:∀i:Fin 25,goodCell 0 10 (125+i.val)=true:=by decide +kernel
theorem zp0_10_150:∀i:Fin 25,goodCell 0 10 (150+i.val)=true:=by decide +kernel
theorem zp0_10_175:∀i:Fin 25,goodCell 0 10 (175+i.val)=true:=by decide +kernel
theorem zp0_10_200:∀i:Fin 25,goodCell 0 10 (200+i.val)=true:=by decide +kernel
theorem zp0_10_225:∀i:Fin 25,goodCell 0 10 (225+i.val)=true:=by decide +kernel
theorem zpStart0_10:preAbs 0 10 0=0:=by decide +kernel
theorem zpEnd0_10:∀p:Fin 4,preZone 0 p.val 10 250=zoneAmt 0 p.val 10:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
