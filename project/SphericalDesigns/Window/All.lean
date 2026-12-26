import SphericalDesigns.Window.Cells.V00
import SphericalDesigns.Window.Cells.V01
import SphericalDesigns.Window.Cells.V02
import SphericalDesigns.Window.Cells.V03
import SphericalDesigns.Window.Cells.V04
import SphericalDesigns.Window.Cells.V05
import SphericalDesigns.Window.Cells.V06
import SphericalDesigns.Window.Cells.V07
import SphericalDesigns.Window.Cells.V08
import SphericalDesigns.Window.Cells.V09
import SphericalDesigns.Window.Cells.V10
import SphericalDesigns.Window.Cells.V11
import SphericalDesigns.Window.Cells.V12
import SphericalDesigns.Window.Cells.V13
import SphericalDesigns.Window.Cells.V14
import SphericalDesigns.Window.Cells.V15
import SphericalDesigns.Window.Cells.V16
import SphericalDesigns.Window.Cells.V17
import SphericalDesigns.Window.Cells.V18
import SphericalDesigns.Window.Cells.V19
import SphericalDesigns.Window.Cells.V20
import SphericalDesigns.Window.Cells.V21
import SphericalDesigns.Window.Cells.V22
import SphericalDesigns.Window.Cells.V23
import SphericalDesigns.Window.Cells.V24
import SphericalDesigns.Window.Cover

namespace SphericalDesigns.Construction.Window
set_option maxHeartbeats 5000000
set_option maxRecDepth 65536

theorem complete : Coverage := by
  intro i hi
  fin_cases i
  · exact ⟨_,_,Projector.V00.full⟩
  · exact ⟨_,_,Projector.V01.full⟩
  · exact ⟨_,_,Projector.V02.full⟩
  · exact ⟨_,_,Projector.V03.full⟩
  · exact ⟨_,_,Projector.V04.full⟩
  · exact ⟨_,_,Projector.V05.full⟩
  · exact ⟨_,_,Projector.V06.full⟩
  · exact ⟨_,_,Projector.V07.full⟩
  · exact ⟨_,_,Projector.V08.full⟩
  · exact ⟨_,_,Projector.V09.full⟩
  · exact ⟨_,_,Projector.V10.full⟩
  · exact ⟨_,_,Projector.V11.full⟩
  · exact ⟨_,_,Projector.V12.full⟩
  · exact ⟨_,_,Projector.V13.full⟩
  · exact ⟨_,_,Projector.V14.full⟩
  · exact ⟨_,_,Projector.V15.full⟩
  · exact ⟨_,_,Projector.V16.full⟩
  · exact ⟨_,_,Projector.V17.full⟩
  · exact ⟨_,_,Projector.V18.full⟩
  · exact ⟨_,_,Projector.V19.full⟩
  · exact ⟨_,_,Projector.V20.full⟩
  · exact ⟨_,_,Projector.V21.full⟩
  · exact ⟨_,_,Projector.V22.full⟩
  · exact ⟨_,_,Projector.V23.full⟩
  · exact ⟨_,_,Projector.V24.full⟩
  · exact False.elim (Nat.lt_irrefl 25 hi)

end SphericalDesigns.Construction.Window
