import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FA05
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Ares5:∀k:Fin 25, |residual Ain Av (125+k.val)|≤4723324159326496:=by
 intro k;rw[fast_res,fast_Ain,fast_Av,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Az125
 · exact Fast.Az126
 · exact Fast.Az127
 · exact Fast.Az128
 · exact Fast.Az129
 · exact Fast.Az130
 · exact Fast.Az131
 · exact Fast.Az132
 · exact Fast.Az133
 · exact Fast.Az134
 · exact Fast.Az135
 · exact Fast.Az136
 · exact Fast.Az137
 · exact Fast.Az138
 · exact Fast.Az139
 · exact Fast.Az140
 · exact Fast.Az141
 · exact Fast.Az142
 · exact Fast.Az143
 · exact Fast.Az144
 · exact Fast.Az145
 · exact Fast.Az146
 · exact Fast.Az147
 · exact Fast.Az148
 · exact Fast.Az149
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
