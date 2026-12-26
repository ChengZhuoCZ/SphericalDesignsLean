import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows629 : Fast.Chunk cfg 629 2 :=
  Fast.Band.valid (r:=8) (k:=14) (s:=1) (by decide +kernel)
theorem rows631 : Fast.Chunk cfg 631 2 :=
  Fast.Band.valid (r:=8) (k:=16) (s:=1) (by decide +kernel)
theorem rows633 : Fast.Chunk cfg 633 2 :=
  Fast.Band.valid (r:=8) (k:=18) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
