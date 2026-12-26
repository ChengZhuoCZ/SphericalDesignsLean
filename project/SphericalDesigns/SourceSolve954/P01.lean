import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FP01
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Pres1:∀k:Fin 25, |residual Pin Pv (25+k.val)|≤2422738559588528:=by
 intro k;rw[fast_res,fast_Pin,fast_Pv,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Pz25
 · exact Fast.Pz26
 · exact Fast.Pz27
 · exact Fast.Pz28
 · exact Fast.Pz29
 · exact Fast.Pz30
 · exact Fast.Pz31
 · exact Fast.Pz32
 · exact Fast.Pz33
 · exact Fast.Pz34
 · exact Fast.Pz35
 · exact Fast.Pz36
 · exact Fast.Pz37
 · exact Fast.Pz38
 · exact Fast.Pz39
 · exact Fast.Pz40
 · exact Fast.Pz41
 · exact Fast.Pz42
 · exact Fast.Pz43
 · exact Fast.Pz44
 · exact Fast.Pz45
 · exact Fast.Pz46
 · exact Fast.Pz47
 · exact Fast.Pz48
 · exact Fast.Pz49
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
