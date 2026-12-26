import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FP08
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Pres8:∀k:Fin 25, |residual Pin Pv (200+k.val)|≤2422738559588528:=by
 intro k;rw[fast_res,fast_Pin,fast_Pv,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Pz200
 · exact Fast.Pz201
 · exact Fast.Pz202
 · exact Fast.Pz203
 · exact Fast.Pz204
 · exact Fast.Pz205
 · exact Fast.Pz206
 · exact Fast.Pz207
 · exact Fast.Pz208
 · exact Fast.Pz209
 · exact Fast.Pz210
 · exact Fast.Pz211
 · exact Fast.Pz212
 · exact Fast.Pz213
 · exact Fast.Pz214
 · exact Fast.Pz215
 · exact Fast.Pz216
 · exact Fast.Pz217
 · exact Fast.Pz218
 · exact Fast.Pz219
 · exact Fast.Pz220
 · exact Fast.Pz221
 · exact Fast.Pz222
 · exact Fast.Pz223
 · exact Fast.Pz224
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
