import SphericalDesigns.TransitionImage.B00
import SphericalDesigns.TransitionImage.B01
import SphericalDesigns.TransitionImage.B02
import SphericalDesigns.TransitionImage.B03
import SphericalDesigns.TransitionImage.B04
import SphericalDesigns.TransitionImage.B05
import SphericalDesigns.TransitionImage.B06
import SphericalDesigns.TransitionImage.B07
import SphericalDesigns.TransitionImage.B08
import SphericalDesigns.TransitionImage.B09
import SphericalDesigns.TransitionImage.B10
import SphericalDesigns.TransitionImage.B11
import SphericalDesigns.TransitionImage.B12
import SphericalDesigns.TransitionImage.B13
import SphericalDesigns.TransitionImage.B14
import SphericalDesigns.TransitionImage.B15
import SphericalDesigns.TransitionImage.B16
import SphericalDesigns.TransitionImage.B17
import SphericalDesigns.TransitionImage.B18
import SphericalDesigns.TransitionImage.B19
import SphericalDesigns.TransitionImage.B20
import SphericalDesigns.TransitionImage.B21
import SphericalDesigns.TransitionImage.B22
import SphericalDesigns.TransitionImage.B23
import SphericalDesigns.TransitionImage.B24
import SphericalDesigns.TransitionImage.B25
import SphericalDesigns.AllTransitionBoxes
namespace SphericalDesigns.Construction.Transition.Geom.Tables
def image (k:Fin 26):Array Raw:=match k.val with
  | 0 => image00
  | 1 => image01
  | 2 => image02
  | 3 => image03
  | 4 => image04
  | 5 => image05
  | 6 => image06
  | 7 => image07
  | 8 => image08
  | 9 => image09
  | 10 => image10
  | 11 => image11
  | 12 => image12
  | 13 => image13
  | 14 => image14
  | 15 => image15
  | 16 => image16
  | 17 => image17
  | 18 => image18
  | 19 => image19
  | 20 => image20
  | 21 => image21
  | 22 => image22
  | 23 => image23
  | 24 => image24
  | _ => image25
theorem all_image (k:Fin 26)(d:Fin 126): imageFits (atRing (grid k) d) (atRing (image k) d) d.val := by
  fin_cases k
  · exact image00_checked d
  · exact image01_checked d
  · exact image02_checked d
  · exact image03_checked d
  · exact image04_checked d
  · exact image05_checked d
  · exact image06_checked d
  · exact image07_checked d
  · exact image08_checked d
  · exact image09_checked d
  · exact image10_checked d
  · exact image11_checked d
  · exact image12_checked d
  · exact image13_checked d
  · exact image14_checked d
  · exact image15_checked d
  · exact image16_checked d
  · exact image17_checked d
  · exact image18_checked d
  · exact image19_checked d
  · exact image20_checked d
  · exact image21_checked d
  · exact image22_checked d
  · exact image23_checked d
  · exact image24_checked d
  · exact image25_checked d
end SphericalDesigns.Construction.Transition.Geom.Tables
