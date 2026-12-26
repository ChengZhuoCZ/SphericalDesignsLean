import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FA09
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Ares9:∀k:Fin 25, |residual Ain Av (225+k.val)|≤4723324159326496:=by
 intro k;rw[fast_res,fast_Ain,fast_Av,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Az225
 · exact Fast.Az226
 · exact Fast.Az227
 · exact Fast.Az228
 · exact Fast.Az229
 · exact Fast.Az230
 · exact Fast.Az231
 · exact Fast.Az232
 · exact Fast.Az233
 · exact Fast.Az234
 · exact Fast.Az235
 · exact Fast.Az236
 · exact Fast.Az237
 · exact Fast.Az238
 · exact Fast.Az239
 · exact Fast.Az240
 · exact Fast.Az241
 · exact Fast.Az242
 · exact Fast.Az243
 · exact Fast.Az244
 · exact Fast.Az245
 · exact Fast.Az246
 · exact Fast.Az247
 · exact Fast.Az248
 · exact Fast.Az249
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
