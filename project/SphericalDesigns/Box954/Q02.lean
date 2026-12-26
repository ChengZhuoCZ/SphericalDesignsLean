import SphericalDesigns.Box954.ZonePrefix
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxHeartbeats 0
set_option maxRecDepth 65536
theorem zp0_2_0:∀i:Fin 25,goodCell 0 2 (0+i.val)=true:=by decide +kernel
theorem zp0_2_25:∀i:Fin 25,goodCell 0 2 (25+i.val)=true:=by decide +kernel
theorem zp0_2_50:∀i:Fin 25,goodCell 0 2 (50+i.val)=true:=by decide +kernel
theorem zp0_2_75:∀i:Fin 25,goodCell 0 2 (75+i.val)=true:=by decide +kernel
theorem zp0_2_100:∀i:Fin 25,goodCell 0 2 (100+i.val)=true:=by decide +kernel
theorem zp0_2_125:∀i:Fin 25,goodCell 0 2 (125+i.val)=true:=by decide +kernel
theorem zp0_2_150:∀i:Fin 25,goodCell 0 2 (150+i.val)=true:=by decide +kernel
theorem zp0_2_175:∀i:Fin 25,goodCell 0 2 (175+i.val)=true:=by decide +kernel
theorem zp0_2_200:∀i:Fin 25,goodCell 0 2 (200+i.val)=true:=by decide +kernel
theorem zp0_2_225:∀i:Fin 25,goodCell 0 2 (225+i.val)=true:=by decide +kernel
theorem zpStart0_2:preAbs 0 2 0=0:=by decide +kernel
theorem zpEnd0_2:∀p:Fin 4,preZone 0 p.val 2 250=zoneAmt 0 p.val 2:=by decide +kernel
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
