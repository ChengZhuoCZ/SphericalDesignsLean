import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_11_0:∀i:Fin 25,goodCell 0 11 (0+i.val)=true:=by decide +kernel
theorem zp0_11_25:∀i:Fin 25,goodCell 0 11 (25+i.val)=true:=by decide +kernel
theorem zp0_11_50:∀i:Fin 25,goodCell 0 11 (50+i.val)=true:=by decide +kernel
theorem zp0_11_75:∀i:Fin 25,goodCell 0 11 (75+i.val)=true:=by decide +kernel
theorem zp0_11_100:∀i:Fin 25,goodCell 0 11 (100+i.val)=true:=by decide +kernel
theorem zp0_11_125:∀i:Fin 25,goodCell 0 11 (125+i.val)=true:=by decide +kernel
theorem zp0_11_150:∀i:Fin 25,goodCell 0 11 (150+i.val)=true:=by decide +kernel
theorem zp0_11_175:∀i:Fin 25,goodCell 0 11 (175+i.val)=true:=by decide +kernel
theorem zp0_11_200:∀i:Fin 25,goodCell 0 11 (200+i.val)=true:=by decide +kernel
theorem zp0_11_225:∀i:Fin 25,goodCell 0 11 (225+i.val)=true:=by decide +kernel
theorem zpStart0_11:preAbs 0 11 0=0:=by decide +kernel
theorem zpEnd0_11:∀p:Fin 4,preZone 0 p.val 11 250=zoneAmt 0 p.val 11:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
