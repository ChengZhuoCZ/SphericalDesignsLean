import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FP05
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Pres5:∀k:Fin 25, |residual Pin Pv (125+k.val)|≤2422738559588528:=by
 intro k;rw[fast_res,fast_Pin,fast_Pv,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Pz125
 · exact Fast.Pz126
 · exact Fast.Pz127
 · exact Fast.Pz128
 · exact Fast.Pz129
 · exact Fast.Pz130
 · exact Fast.Pz131
 · exact Fast.Pz132
 · exact Fast.Pz133
 · exact Fast.Pz134
 · exact Fast.Pz135
 · exact Fast.Pz136
 · exact Fast.Pz137
 · exact Fast.Pz138
 · exact Fast.Pz139
 · exact Fast.Pz140
 · exact Fast.Pz141
 · exact Fast.Pz142
 · exact Fast.Pz143
 · exact Fast.Pz144
 · exact Fast.Pz145
 · exact Fast.Pz146
 · exact Fast.Pz147
 · exact Fast.Pz148
 · exact Fast.Pz149
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
