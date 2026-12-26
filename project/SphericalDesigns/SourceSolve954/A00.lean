import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FA00
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Ares0:∀k:Fin 25, |residual Ain Av (0+k.val)|≤4723324159326496:=by
 intro k;rw[fast_res,fast_Ain,fast_Av,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Az0
 · exact Fast.Az1
 · exact Fast.Az2
 · exact Fast.Az3
 · exact Fast.Az4
 · exact Fast.Az5
 · exact Fast.Az6
 · exact Fast.Az7
 · exact Fast.Az8
 · exact Fast.Az9
 · exact Fast.Az10
 · exact Fast.Az11
 · exact Fast.Az12
 · exact Fast.Az13
 · exact Fast.Az14
 · exact Fast.Az15
 · exact Fast.Az16
 · exact Fast.Az17
 · exact Fast.Az18
 · exact Fast.Az19
 · exact Fast.Az20
 · exact Fast.Az21
 · exact Fast.Az22
 · exact Fast.Az23
 · exact Fast.Az24
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
