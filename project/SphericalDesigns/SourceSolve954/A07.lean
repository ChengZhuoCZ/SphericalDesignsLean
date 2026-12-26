import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FA07
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Ares7:∀k:Fin 25, |residual Ain Av (175+k.val)|≤4723324159326496:=by
 intro k;rw[fast_res,fast_Ain,fast_Av,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Az175
 · exact Fast.Az176
 · exact Fast.Az177
 · exact Fast.Az178
 · exact Fast.Az179
 · exact Fast.Az180
 · exact Fast.Az181
 · exact Fast.Az182
 · exact Fast.Az183
 · exact Fast.Az184
 · exact Fast.Az185
 · exact Fast.Az186
 · exact Fast.Az187
 · exact Fast.Az188
 · exact Fast.Az189
 · exact Fast.Az190
 · exact Fast.Az191
 · exact Fast.Az192
 · exact Fast.Az193
 · exact Fast.Az194
 · exact Fast.Az195
 · exact Fast.Az196
 · exact Fast.Az197
 · exact Fast.Az198
 · exact Fast.Az199
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
