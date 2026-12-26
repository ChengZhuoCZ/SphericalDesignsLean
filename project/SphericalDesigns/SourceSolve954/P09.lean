import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FP09
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Pres9:∀k:Fin 25, |residual Pin Pv (225+k.val)|≤2422738559588528:=by
 intro k;rw[fast_res,fast_Pin,fast_Pv,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Pz225
 · exact Fast.Pz226
 · exact Fast.Pz227
 · exact Fast.Pz228
 · exact Fast.Pz229
 · exact Fast.Pz230
 · exact Fast.Pz231
 · exact Fast.Pz232
 · exact Fast.Pz233
 · exact Fast.Pz234
 · exact Fast.Pz235
 · exact Fast.Pz236
 · exact Fast.Pz237
 · exact Fast.Pz238
 · exact Fast.Pz239
 · exact Fast.Pz240
 · exact Fast.Pz241
 · exact Fast.Pz242
 · exact Fast.Pz243
 · exact Fast.Pz244
 · exact Fast.Pz245
 · exact Fast.Pz246
 · exact Fast.Pz247
 · exact Fast.Pz248
 · exact Fast.Pz249
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
