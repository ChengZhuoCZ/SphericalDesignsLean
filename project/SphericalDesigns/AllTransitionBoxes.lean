import SphericalDesigns.TransitionBox.B00
import SphericalDesigns.TransitionBox.B01
import SphericalDesigns.TransitionBox.B02
import SphericalDesigns.TransitionBox.B03
import SphericalDesigns.TransitionBox.B04
import SphericalDesigns.TransitionBox.B05
import SphericalDesigns.TransitionBox.B06
import SphericalDesigns.TransitionBox.B07
import SphericalDesigns.TransitionBox.B08
import SphericalDesigns.TransitionBox.B09
import SphericalDesigns.TransitionBox.B10
import SphericalDesigns.TransitionBox.B11
import SphericalDesigns.TransitionBox.B12
import SphericalDesigns.TransitionBox.B13
import SphericalDesigns.TransitionBox.B14
import SphericalDesigns.TransitionBox.B15
import SphericalDesigns.TransitionBox.B16
import SphericalDesigns.TransitionBox.B17
import SphericalDesigns.TransitionBox.B18
import SphericalDesigns.TransitionBox.B19
import SphericalDesigns.TransitionBox.B20
import SphericalDesigns.TransitionBox.B21
import SphericalDesigns.TransitionBox.B22
import SphericalDesigns.TransitionBox.B23
import SphericalDesigns.TransitionBox.B24
import SphericalDesigns.TransitionBox.B25
namespace SphericalDesigns.Construction.Transition.Geom.Tables
def grid (k:Fin 26):Array Raw:=match k.val with
  | 0 => grid00
  | 1 => grid01
  | 2 => grid02
  | 3 => grid03
  | 4 => grid04
  | 5 => grid05
  | 6 => grid06
  | 7 => grid07
  | 8 => grid08
  | 9 => grid09
  | 10 => grid10
  | 11 => grid11
  | 12 => grid12
  | 13 => grid13
  | 14 => grid14
  | 15 => grid15
  | 16 => grid16
  | 17 => grid17
  | 18 => grid18
  | 19 => grid19
  | 20 => grid20
  | 21 => grid21
  | 22 => grid22
  | 23 => grid23
  | 24 => grid24
  | _ => grid25
theorem all_grid (k:Fin 26)(d:Fin 126): (atRing (grid k) d).checkCell (mass0 k d) d.val := by
  fin_cases k
  · exact grid00_checked d
  · exact grid01_checked d
  · exact grid02_checked d
  · exact grid03_checked d
  · exact grid04_checked d
  · exact grid05_checked d
  · exact grid06_checked d
  · exact grid07_checked d
  · exact grid08_checked d
  · exact grid09_checked d
  · exact grid10_checked d
  · exact grid11_checked d
  · exact grid12_checked d
  · exact grid13_checked d
  · exact grid14_checked d
  · exact grid15_checked d
  · exact grid16_checked d
  · exact grid17_checked d
  · exact grid18_checked d
  · exact grid19_checked d
  · exact grid20_checked d
  · exact grid21_checked d
  · exact grid22_checked d
  · exact grid23_checked d
  · exact grid24_checked d
  · exact grid25_checked d
end SphericalDesigns.Construction.Transition.Geom.Tables
