import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FA04
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Ares4:∀k:Fin 25, |residual Ain Av (100+k.val)|≤4723324159326496:=by
 intro k;rw[fast_res,fast_Ain,fast_Av,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Az100
 · exact Fast.Az101
 · exact Fast.Az102
 · exact Fast.Az103
 · exact Fast.Az104
 · exact Fast.Az105
 · exact Fast.Az106
 · exact Fast.Az107
 · exact Fast.Az108
 · exact Fast.Az109
 · exact Fast.Az110
 · exact Fast.Az111
 · exact Fast.Az112
 · exact Fast.Az113
 · exact Fast.Az114
 · exact Fast.Az115
 · exact Fast.Az116
 · exact Fast.Az117
 · exact Fast.Az118
 · exact Fast.Az119
 · exact Fast.Az120
 · exact Fast.Az121
 · exact Fast.Az122
 · exact Fast.Az123
 · exact Fast.Az124
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
