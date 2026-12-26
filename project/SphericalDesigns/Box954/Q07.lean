import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_7_0:∀i:Fin 25,goodCell 0 7 (0+i.val)=true:=by decide +kernel
theorem zp0_7_25:∀i:Fin 25,goodCell 0 7 (25+i.val)=true:=by decide +kernel
theorem zp0_7_50:∀i:Fin 25,goodCell 0 7 (50+i.val)=true:=by decide +kernel
theorem zp0_7_75:∀i:Fin 25,goodCell 0 7 (75+i.val)=true:=by decide +kernel
theorem zp0_7_100:∀i:Fin 25,goodCell 0 7 (100+i.val)=true:=by decide +kernel
theorem zp0_7_125:∀i:Fin 25,goodCell 0 7 (125+i.val)=true:=by decide +kernel
theorem zp0_7_150:∀i:Fin 25,goodCell 0 7 (150+i.val)=true:=by decide +kernel
theorem zp0_7_175:∀i:Fin 25,goodCell 0 7 (175+i.val)=true:=by decide +kernel
theorem zp0_7_200:∀i:Fin 25,goodCell 0 7 (200+i.val)=true:=by decide +kernel
theorem zp0_7_225:∀i:Fin 25,goodCell 0 7 (225+i.val)=true:=by decide +kernel
theorem zpStart0_7:preAbs 0 7 0=0:=by decide +kernel
theorem zpEnd0_7:∀p:Fin 4,preZone 0 p.val 7 250=zoneAmt 0 p.val 7:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
