import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FA02
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Ares2:∀k:Fin 25, |residual Ain Av (50+k.val)|≤4723324159326496:=by
 intro k;rw[fast_res,fast_Ain,fast_Av,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Az50
 · exact Fast.Az51
 · exact Fast.Az52
 · exact Fast.Az53
 · exact Fast.Az54
 · exact Fast.Az55
 · exact Fast.Az56
 · exact Fast.Az57
 · exact Fast.Az58
 · exact Fast.Az59
 · exact Fast.Az60
 · exact Fast.Az61
 · exact Fast.Az62
 · exact Fast.Az63
 · exact Fast.Az64
 · exact Fast.Az65
 · exact Fast.Az66
 · exact Fast.Az67
 · exact Fast.Az68
 · exact Fast.Az69
 · exact Fast.Az70
 · exact Fast.Az71
 · exact Fast.Az72
 · exact Fast.Az73
 · exact Fast.Az74
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
