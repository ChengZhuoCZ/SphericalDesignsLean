import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FA03
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Ares3:∀k:Fin 25, |residual Ain Av (75+k.val)|≤4723324159326496:=by
 intro k;rw[fast_res,fast_Ain,fast_Av,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Az75
 · exact Fast.Az76
 · exact Fast.Az77
 · exact Fast.Az78
 · exact Fast.Az79
 · exact Fast.Az80
 · exact Fast.Az81
 · exact Fast.Az82
 · exact Fast.Az83
 · exact Fast.Az84
 · exact Fast.Az85
 · exact Fast.Az86
 · exact Fast.Az87
 · exact Fast.Az88
 · exact Fast.Az89
 · exact Fast.Az90
 · exact Fast.Az91
 · exact Fast.Az92
 · exact Fast.Az93
 · exact Fast.Az94
 · exact Fast.Az95
 · exact Fast.Az96
 · exact Fast.Az97
 · exact Fast.Az98
 · exact Fast.Az99
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
