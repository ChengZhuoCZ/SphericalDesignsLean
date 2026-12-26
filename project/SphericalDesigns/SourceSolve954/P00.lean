import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FP00
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Pres0:∀k:Fin 25, |residual Pin Pv (0+k.val)|≤2422738559588528:=by
 intro k;rw[fast_res,fast_Pin,fast_Pv,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Pz0
 · exact Fast.Pz1
 · exact Fast.Pz2
 · exact Fast.Pz3
 · exact Fast.Pz4
 · exact Fast.Pz5
 · exact Fast.Pz6
 · exact Fast.Pz7
 · exact Fast.Pz8
 · exact Fast.Pz9
 · exact Fast.Pz10
 · exact Fast.Pz11
 · exact Fast.Pz12
 · exact Fast.Pz13
 · exact Fast.Pz14
 · exact Fast.Pz15
 · exact Fast.Pz16
 · exact Fast.Pz17
 · exact Fast.Pz18
 · exact Fast.Pz19
 · exact Fast.Pz20
 · exact Fast.Pz21
 · exact Fast.Pz22
 · exact Fast.Pz23
 · exact Fast.Pz24
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
