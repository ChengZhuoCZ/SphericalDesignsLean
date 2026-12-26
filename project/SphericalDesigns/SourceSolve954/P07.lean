import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FP07
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Pres7:∀k:Fin 25, |residual Pin Pv (175+k.val)|≤2422738559588528:=by
 intro k;rw[fast_res,fast_Pin,fast_Pv,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Pz175
 · exact Fast.Pz176
 · exact Fast.Pz177
 · exact Fast.Pz178
 · exact Fast.Pz179
 · exact Fast.Pz180
 · exact Fast.Pz181
 · exact Fast.Pz182
 · exact Fast.Pz183
 · exact Fast.Pz184
 · exact Fast.Pz185
 · exact Fast.Pz186
 · exact Fast.Pz187
 · exact Fast.Pz188
 · exact Fast.Pz189
 · exact Fast.Pz190
 · exact Fast.Pz191
 · exact Fast.Pz192
 · exact Fast.Pz193
 · exact Fast.Pz194
 · exact Fast.Pz195
 · exact Fast.Pz196
 · exact Fast.Pz197
 · exact Fast.Pz198
 · exact Fast.Pz199
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
