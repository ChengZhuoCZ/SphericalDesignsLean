import SphericalDesigns.SourceSolve954.FastData
import SphericalDesigns.SourceSolve954.SourceData
import SphericalDesigns.SourceSolve954.AWords
import SphericalDesigns.SourceSolve954.PWords
namespace SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
set_option maxHeartbeats 0
set_option maxRecDepth 50000
private theorem base_centers : ∀(n:Fin 125)(r c:Bool), center n.val r c=Fast.cen n.val r c :=by decide +kernel
theorem fast_cell (i j:ℕ):cellT i j=Fast.cell i j:=by
 dsimp only[cellT,Fast.cell,di,sc]
 by_cases z:i%125+j%125+1≤125
 · simp only[if_pos z];exact congrArg (fun x:ℤ=>(if i=j then (1:ℤ) else 0)*281474976710656-x) (base_centers ⟨_,by omega⟩ _ _)
 · simp only[if_neg z];rfl
theorem fast_res (b v:Array ℤ)(i:ℕ): residual b v i=Fast.res b v i:=by
 unfold residual Fast.res; simp_rw [fast_cell];rfl
theorem fast_Ain : Ain=Fast.Ain:=by decide +kernel
theorem fast_Av : Av=Fast.Av:=by decide +kernel
theorem fast_Pin : Pin=Fast.Pin:=by decide +kernel
theorem fast_Pv : Pv=Fast.Pv:=by decide +kernel
end SphericalDesigns.Construction.Latitude.Kernel.Characteristic.Direct954.SourceSolve
