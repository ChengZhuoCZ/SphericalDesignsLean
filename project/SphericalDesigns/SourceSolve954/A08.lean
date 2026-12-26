import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FA08
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Ares8:∀k:Fin 25, |residual Ain Av (200+k.val)|≤4723324159326496:=by
 intro k;rw[fast_res,fast_Ain,fast_Av,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Az200
 · exact Fast.Az201
 · exact Fast.Az202
 · exact Fast.Az203
 · exact Fast.Az204
 · exact Fast.Az205
 · exact Fast.Az206
 · exact Fast.Az207
 · exact Fast.Az208
 · exact Fast.Az209
 · exact Fast.Az210
 · exact Fast.Az211
 · exact Fast.Az212
 · exact Fast.Az213
 · exact Fast.Az214
 · exact Fast.Az215
 · exact Fast.Az216
 · exact Fast.Az217
 · exact Fast.Az218
 · exact Fast.Az219
 · exact Fast.Az220
 · exact Fast.Az221
 · exact Fast.Az222
 · exact Fast.Az223
 · exact Fast.Az224
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
