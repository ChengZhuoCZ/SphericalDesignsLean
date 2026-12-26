import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_6_0:∀i:Fin 25,goodCell 0 6 (0+i.val)=true:=by decide +kernel
theorem zp0_6_25:∀i:Fin 25,goodCell 0 6 (25+i.val)=true:=by decide +kernel
theorem zp0_6_50:∀i:Fin 25,goodCell 0 6 (50+i.val)=true:=by decide +kernel
theorem zp0_6_75:∀i:Fin 25,goodCell 0 6 (75+i.val)=true:=by decide +kernel
theorem zp0_6_100:∀i:Fin 25,goodCell 0 6 (100+i.val)=true:=by decide +kernel
theorem zp0_6_125:∀i:Fin 25,goodCell 0 6 (125+i.val)=true:=by decide +kernel
theorem zp0_6_150:∀i:Fin 25,goodCell 0 6 (150+i.val)=true:=by decide +kernel
theorem zp0_6_175:∀i:Fin 25,goodCell 0 6 (175+i.val)=true:=by decide +kernel
theorem zp0_6_200:∀i:Fin 25,goodCell 0 6 (200+i.val)=true:=by decide +kernel
theorem zp0_6_225:∀i:Fin 25,goodCell 0 6 (225+i.val)=true:=by decide +kernel
theorem zpStart0_6:preAbs 0 6 0=0:=by decide +kernel
theorem zpEnd0_6:∀p:Fin 4,preZone 0 p.val 6 250=zoneAmt 0 p.val 6:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
