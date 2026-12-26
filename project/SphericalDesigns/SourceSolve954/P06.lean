import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FP06
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Pres6:∀k:Fin 25, |residual Pin Pv (150+k.val)|≤2422738559588528:=by
 intro k;rw[fast_res,fast_Pin,fast_Pv,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Pz150
 · exact Fast.Pz151
 · exact Fast.Pz152
 · exact Fast.Pz153
 · exact Fast.Pz154
 · exact Fast.Pz155
 · exact Fast.Pz156
 · exact Fast.Pz157
 · exact Fast.Pz158
 · exact Fast.Pz159
 · exact Fast.Pz160
 · exact Fast.Pz161
 · exact Fast.Pz162
 · exact Fast.Pz163
 · exact Fast.Pz164
 · exact Fast.Pz165
 · exact Fast.Pz166
 · exact Fast.Pz167
 · exact Fast.Pz168
 · exact Fast.Pz169
 · exact Fast.Pz170
 · exact Fast.Pz171
 · exact Fast.Pz172
 · exact Fast.Pz173
 · exact Fast.Pz174
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
