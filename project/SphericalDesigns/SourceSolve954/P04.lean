import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FP04
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Pres4:∀k:Fin 25, |residual Pin Pv (100+k.val)|≤2422738559588528:=by
 intro k;rw[fast_res,fast_Pin,fast_Pv,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Pz100
 · exact Fast.Pz101
 · exact Fast.Pz102
 · exact Fast.Pz103
 · exact Fast.Pz104
 · exact Fast.Pz105
 · exact Fast.Pz106
 · exact Fast.Pz107
 · exact Fast.Pz108
 · exact Fast.Pz109
 · exact Fast.Pz110
 · exact Fast.Pz111
 · exact Fast.Pz112
 · exact Fast.Pz113
 · exact Fast.Pz114
 · exact Fast.Pz115
 · exact Fast.Pz116
 · exact Fast.Pz117
 · exact Fast.Pz118
 · exact Fast.Pz119
 · exact Fast.Pz120
 · exact Fast.Pz121
 · exact Fast.Pz122
 · exact Fast.Pz123
 · exact Fast.Pz124
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
