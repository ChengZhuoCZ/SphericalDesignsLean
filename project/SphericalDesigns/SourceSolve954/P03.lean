import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FP03
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Pres3:∀k:Fin 25, |residual Pin Pv (75+k.val)|≤2422738559588528:=by
 intro k;rw[fast_res,fast_Pin,fast_Pv,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Pz75
 · exact Fast.Pz76
 · exact Fast.Pz77
 · exact Fast.Pz78
 · exact Fast.Pz79
 · exact Fast.Pz80
 · exact Fast.Pz81
 · exact Fast.Pz82
 · exact Fast.Pz83
 · exact Fast.Pz84
 · exact Fast.Pz85
 · exact Fast.Pz86
 · exact Fast.Pz87
 · exact Fast.Pz88
 · exact Fast.Pz89
 · exact Fast.Pz90
 · exact Fast.Pz91
 · exact Fast.Pz92
 · exact Fast.Pz93
 · exact Fast.Pz94
 · exact Fast.Pz95
 · exact Fast.Pz96
 · exact Fast.Pz97
 · exact Fast.Pz98
 · exact Fast.Pz99
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
