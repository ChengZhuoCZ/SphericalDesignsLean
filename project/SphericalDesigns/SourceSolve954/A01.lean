import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FA01
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Ares1:∀k:Fin 25, |residual Ain Av (25+k.val)|≤4723324159326496:=by
 intro k;rw[fast_res,fast_Ain,fast_Av,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Az25
 · exact Fast.Az26
 · exact Fast.Az27
 · exact Fast.Az28
 · exact Fast.Az29
 · exact Fast.Az30
 · exact Fast.Az31
 · exact Fast.Az32
 · exact Fast.Az33
 · exact Fast.Az34
 · exact Fast.Az35
 · exact Fast.Az36
 · exact Fast.Az37
 · exact Fast.Az38
 · exact Fast.Az39
 · exact Fast.Az40
 · exact Fast.Az41
 · exact Fast.Az42
 · exact Fast.Az43
 · exact Fast.Az44
 · exact Fast.Az45
 · exact Fast.Az46
 · exact Fast.Az47
 · exact Fast.Az48
 · exact Fast.Az49
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
