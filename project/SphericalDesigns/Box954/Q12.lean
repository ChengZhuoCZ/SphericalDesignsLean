import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_12_0:∀i:Fin 25,goodCell 0 12 (0+i.val)=true:=by decide +kernel
theorem zp0_12_25:∀i:Fin 25,goodCell 0 12 (25+i.val)=true:=by decide +kernel
theorem zp0_12_50:∀i:Fin 25,goodCell 0 12 (50+i.val)=true:=by decide +kernel
theorem zp0_12_75:∀i:Fin 25,goodCell 0 12 (75+i.val)=true:=by decide +kernel
theorem zp0_12_100:∀i:Fin 25,goodCell 0 12 (100+i.val)=true:=by decide +kernel
theorem zp0_12_125:∀i:Fin 25,goodCell 0 12 (125+i.val)=true:=by decide +kernel
theorem zp0_12_150:∀i:Fin 25,goodCell 0 12 (150+i.val)=true:=by decide +kernel
theorem zp0_12_175:∀i:Fin 25,goodCell 0 12 (175+i.val)=true:=by decide +kernel
theorem zp0_12_200:∀i:Fin 25,goodCell 0 12 (200+i.val)=true:=by decide +kernel
theorem zp0_12_225:∀i:Fin 25,goodCell 0 12 (225+i.val)=true:=by decide +kernel
theorem zpStart0_12:preAbs 0 12 0=0:=by decide +kernel
theorem zpEnd0_12:∀p:Fin 4,preZone 0 p.val 12 250=zoneAmt 0 p.val 12:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
