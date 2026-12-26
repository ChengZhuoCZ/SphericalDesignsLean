import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_4_0:∀i:Fin 25,goodCell 0 4 (0+i.val)=true:=by decide +kernel
theorem zp0_4_25:∀i:Fin 25,goodCell 0 4 (25+i.val)=true:=by decide +kernel
theorem zp0_4_50:∀i:Fin 25,goodCell 0 4 (50+i.val)=true:=by decide +kernel
theorem zp0_4_75:∀i:Fin 25,goodCell 0 4 (75+i.val)=true:=by decide +kernel
theorem zp0_4_100:∀i:Fin 25,goodCell 0 4 (100+i.val)=true:=by decide +kernel
theorem zp0_4_125:∀i:Fin 25,goodCell 0 4 (125+i.val)=true:=by decide +kernel
theorem zp0_4_150:∀i:Fin 25,goodCell 0 4 (150+i.val)=true:=by decide +kernel
theorem zp0_4_175:∀i:Fin 25,goodCell 0 4 (175+i.val)=true:=by decide +kernel
theorem zp0_4_200:∀i:Fin 25,goodCell 0 4 (200+i.val)=true:=by decide +kernel
theorem zp0_4_225:∀i:Fin 25,goodCell 0 4 (225+i.val)=true:=by decide +kernel
theorem zpStart0_4:preAbs 0 4 0=0:=by decide +kernel
theorem zpEnd0_4:∀p:Fin 4,preZone 0 p.val 4 250=zoneAmt 0 p.val 4:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
