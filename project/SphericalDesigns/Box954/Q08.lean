import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_8_0:∀i:Fin 25,goodCell 0 8 (0+i.val)=true:=by decide +kernel
theorem zp0_8_25:∀i:Fin 25,goodCell 0 8 (25+i.val)=true:=by decide +kernel
theorem zp0_8_50:∀i:Fin 25,goodCell 0 8 (50+i.val)=true:=by decide +kernel
theorem zp0_8_75:∀i:Fin 25,goodCell 0 8 (75+i.val)=true:=by decide +kernel
theorem zp0_8_100:∀i:Fin 25,goodCell 0 8 (100+i.val)=true:=by decide +kernel
theorem zp0_8_125:∀i:Fin 25,goodCell 0 8 (125+i.val)=true:=by decide +kernel
theorem zp0_8_150:∀i:Fin 25,goodCell 0 8 (150+i.val)=true:=by decide +kernel
theorem zp0_8_175:∀i:Fin 25,goodCell 0 8 (175+i.val)=true:=by decide +kernel
theorem zp0_8_200:∀i:Fin 25,goodCell 0 8 (200+i.val)=true:=by decide +kernel
theorem zp0_8_225:∀i:Fin 25,goodCell 0 8 (225+i.val)=true:=by decide +kernel
theorem zpStart0_8:preAbs 0 8 0=0:=by decide +kernel
theorem zpEnd0_8:∀p:Fin 4,preZone 0 p.val 8 250=zoneAmt 0 p.val 8:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
