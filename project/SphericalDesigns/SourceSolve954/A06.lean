import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FA06
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Ares6:∀k:Fin 25, |residual Ain Av (150+k.val)|≤4723324159326496:=by
 intro k;rw[fast_res,fast_Ain,fast_Av,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Az150
 · exact Fast.Az151
 · exact Fast.Az152
 · exact Fast.Az153
 · exact Fast.Az154
 · exact Fast.Az155
 · exact Fast.Az156
 · exact Fast.Az157
 · exact Fast.Az158
 · exact Fast.Az159
 · exact Fast.Az160
 · exact Fast.Az161
 · exact Fast.Az162
 · exact Fast.Az163
 · exact Fast.Az164
 · exact Fast.Az165
 · exact Fast.Az166
 · exact Fast.Az167
 · exact Fast.Az168
 · exact Fast.Az169
 · exact Fast.Az170
 · exact Fast.Az171
 · exact Fast.Az172
 · exact Fast.Az173
 · exact Fast.Az174
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
