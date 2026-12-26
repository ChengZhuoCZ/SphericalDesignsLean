import SphericalDesigns.Gram.Patches.P000.B000
import SphericalDesigns.Gram.Patches.P000.B001
import SphericalDesigns.Gram.Patches.P000.B002
import SphericalDesigns.Gram.Patches.P000.B003
import SphericalDesigns.Gram.Patches.P000.B004
import SphericalDesigns.Gram.Patches.P000.B005
import SphericalDesigns.Gram.Patches.P000.B006
import SphericalDesigns.Gram.Patches.P000.B007
import SphericalDesigns.Gram.Patches.P000.B008
import SphericalDesigns.Gram.Patches.P000.B009
import SphericalDesigns.Gram.Patches.P000.B010
import SphericalDesigns.Gram.Patches.P000.B011
import SphericalDesigns.Gram.Patches.P000.B012

namespace SphericalDesigns.Construction.Gram.P000
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 131072
set_option Elab.async false
noncomputable def byBlock : ℕ → Sheet
  | 0 => B000.getLine
  | 1 => B001.getLine
  | 2 => B002.getLine
  | 3 => B003.getLine
  | 4 => B004.getLine
  | 5 => B005.getLine
  | 6 => B006.getLine
  | 7 => B007.getLine
  | 8 => B008.getLine
  | 9 => B009.getLine
  | 10 => B010.getLine
  | 11 => B011.getLine
  | 12 => B012.getLine
  | _ => 0

noncomputable def saved := Patch.pages 36 byBlock
noncomputable def sheet := patch.trim saved
theorem done : patch.ready bank saved 0 patch.top := by
  apply Patch.from_pages (u:=13) (by decide) (by decide +kernel)
  intro j
  fin_cases j
  · exact B000.done
  · exact B001.done
  · exact B002.done
  · exact B003.done
  · exact B004.done
  · exact B005.done
  · exact B006.done
  · exact B007.done
  · exact B008.done
  · exact B009.done
  · exact B010.done
  · exact B011.done
  · exact B012.done

theorem good : Exact bank patch.w sheet := Patch.exact limit bounded done
end
end SphericalDesigns.Construction.Gram.P000
