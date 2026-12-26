import SphericalDesigns.Gram.Patches.P014.B000
import SphericalDesigns.Gram.Patches.P014.B001
import SphericalDesigns.Gram.Patches.P014.B002
import SphericalDesigns.Gram.Patches.P014.B003
import SphericalDesigns.Gram.Patches.P014.B004
import SphericalDesigns.Gram.Patches.P014.B005
import SphericalDesigns.Gram.Patches.P014.B006
import SphericalDesigns.Gram.Patches.P014.B007
import SphericalDesigns.Gram.Patches.P014.B008
import SphericalDesigns.Gram.Patches.P014.B009
import SphericalDesigns.Gram.Patches.P014.B010
import SphericalDesigns.Gram.Patches.P014.B011
import SphericalDesigns.Gram.Patches.P014.B012
import SphericalDesigns.Gram.Patches.P014.B013
import SphericalDesigns.Gram.Patches.P014.B014
import SphericalDesigns.Gram.Patches.P014.B015
import SphericalDesigns.Gram.Patches.P014.B016
import SphericalDesigns.Gram.Patches.P014.B017
import SphericalDesigns.Gram.Patches.P014.B018
import SphericalDesigns.Gram.Patches.P014.B019
import SphericalDesigns.Gram.Patches.P014.B020
import SphericalDesigns.Gram.Patches.P014.B021
import SphericalDesigns.Gram.Patches.P014.B022
import SphericalDesigns.Gram.Patches.P014.B023
import SphericalDesigns.Gram.Patches.P014.B024
import SphericalDesigns.Gram.Patches.P014.B025
import SphericalDesigns.Gram.Patches.P014.B026
import SphericalDesigns.Gram.Patches.P014.B027
import SphericalDesigns.Gram.Patches.P014.B028
import SphericalDesigns.Gram.Patches.P014.B029
import SphericalDesigns.Gram.Patches.P014.B030
import SphericalDesigns.Gram.Patches.P014.B031
import SphericalDesigns.Gram.Patches.P014.B032
import SphericalDesigns.Gram.Patches.P014.B033
import SphericalDesigns.Gram.Patches.P014.B034
import SphericalDesigns.Gram.Patches.P014.B035
import SphericalDesigns.Gram.Patches.P014.B036
import SphericalDesigns.Gram.Patches.P014.B037
import SphericalDesigns.Gram.Patches.P014.B038
import SphericalDesigns.Gram.Patches.P014.B039

namespace SphericalDesigns.Construction.Gram.P014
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
  | 13 => B013.getLine
  | 14 => B014.getLine
  | 15 => B015.getLine
  | 16 => B016.getLine
  | 17 => B017.getLine
  | 18 => B018.getLine
  | 19 => B019.getLine
  | 20 => B020.getLine
  | 21 => B021.getLine
  | 22 => B022.getLine
  | 23 => B023.getLine
  | 24 => B024.getLine
  | 25 => B025.getLine
  | 26 => B026.getLine
  | 27 => B027.getLine
  | 28 => B028.getLine
  | 29 => B029.getLine
  | 30 => B030.getLine
  | 31 => B031.getLine
  | 32 => B032.getLine
  | 33 => B033.getLine
  | 34 => B034.getLine
  | 35 => B035.getLine
  | 36 => B036.getLine
  | 37 => B037.getLine
  | 38 => B038.getLine
  | 39 => B039.getLine
  | _ => 0

noncomputable def saved := Patch.pages 36 byBlock
noncomputable def sheet := patch.trim saved
theorem done : patch.ready bank saved 0 patch.top := by
  apply Patch.from_pages (u:=40) (by decide) (by decide +kernel)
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
  · exact B013.done
  · exact B014.done
  · exact B015.done
  · exact B016.done
  · exact B017.done
  · exact B018.done
  · exact B019.done
  · exact B020.done
  · exact B021.done
  · exact B022.done
  · exact B023.done
  · exact B024.done
  · exact B025.done
  · exact B026.done
  · exact B027.done
  · exact B028.done
  · exact B029.done
  · exact B030.done
  · exact B031.done
  · exact B032.done
  · exact B033.done
  · exact B034.done
  · exact B035.done
  · exact B036.done
  · exact B037.done
  · exact B038.done
  · exact B039.done

theorem good : Exact bank patch.w sheet := Patch.exact limit bounded done
end
end SphericalDesigns.Construction.Gram.P014
