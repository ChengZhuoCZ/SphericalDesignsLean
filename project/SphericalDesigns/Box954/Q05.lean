import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_5_0:∀i:Fin 25,goodCell 0 5 (0+i.val)=true:=by decide +kernel
theorem zp0_5_25:∀i:Fin 25,goodCell 0 5 (25+i.val)=true:=by decide +kernel
theorem zp0_5_50:∀i:Fin 25,goodCell 0 5 (50+i.val)=true:=by decide +kernel
theorem zp0_5_75:∀i:Fin 25,goodCell 0 5 (75+i.val)=true:=by decide +kernel
theorem zp0_5_100:∀i:Fin 25,goodCell 0 5 (100+i.val)=true:=by decide +kernel
theorem zp0_5_125:∀i:Fin 25,goodCell 0 5 (125+i.val)=true:=by decide +kernel
theorem zp0_5_150:∀i:Fin 25,goodCell 0 5 (150+i.val)=true:=by decide +kernel
theorem zp0_5_175:∀i:Fin 25,goodCell 0 5 (175+i.val)=true:=by decide +kernel
theorem zp0_5_200:∀i:Fin 25,goodCell 0 5 (200+i.val)=true:=by decide +kernel
theorem zp0_5_225:∀i:Fin 25,goodCell 0 5 (225+i.val)=true:=by decide +kernel
theorem zpStart0_5:preAbs 0 5 0=0:=by decide +kernel
theorem zpEnd0_5:∀p:Fin 4,preZone 0 p.val 5 250=zoneAmt 0 p.val 5:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
