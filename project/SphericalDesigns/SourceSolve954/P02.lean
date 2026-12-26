import SphericalDesigns.SourceSolve954.FastJoin
import SphericalDesigns.SourceSolve954.FP02
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
theorem Pres2:∀k:Fin 25, |residual Pin Pv (50+k.val)|≤2422738559588528:=by
 intro k;rw[fast_res,fast_Pin,fast_Pv,←Int.natCast_natAbs]; apply Int.ofNat_le.mpr
 fin_cases k
 · exact Fast.Pz50
 · exact Fast.Pz51
 · exact Fast.Pz52
 · exact Fast.Pz53
 · exact Fast.Pz54
 · exact Fast.Pz55
 · exact Fast.Pz56
 · exact Fast.Pz57
 · exact Fast.Pz58
 · exact Fast.Pz59
 · exact Fast.Pz60
 · exact Fast.Pz61
 · exact Fast.Pz62
 · exact Fast.Pz63
 · exact Fast.Pz64
 · exact Fast.Pz65
 · exact Fast.Pz66
 · exact Fast.Pz67
 · exact Fast.Pz68
 · exact Fast.Pz69
 · exact Fast.Pz70
 · exact Fast.Pz71
 · exact Fast.Pz72
 · exact Fast.Pz73
 · exact Fast.Pz74
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
