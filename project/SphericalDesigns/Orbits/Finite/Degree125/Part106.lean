import SphericalDesigns.Orbits.Finite.Degree125.Inputs

namespace SphericalDesigns.Orbits.Degree125
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows629 : Fast.Chunk cfg 629 2 :=
  Fast.Band.valid (r:=15) (k:=0) (s:=2) (by decide +kernel)
theorem rows631 : Fast.Chunk cfg 631 2 :=
  Fast.Band.valid (r:=15) (k:=4) (s:=2) (by decide +kernel)
theorem rows633 : Fast.Chunk cfg 633 2 :=
  Fast.Band.valid (r:=15) (k:=8) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree125
