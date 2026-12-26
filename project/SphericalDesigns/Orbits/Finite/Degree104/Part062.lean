import SphericalDesigns.Orbits.Finite.Degree104.Inputs

namespace SphericalDesigns.Orbits.Degree104
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows370 : Fast.Chunk cfg 370 1 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=1) (by decide +kernel)
theorem rows371 : Fast.Chunk cfg 371 2 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=1) (by decide +kernel)
theorem rows373 : Fast.Chunk cfg 373 2 :=
  Fast.Band.valid (r:=4) (k:=2) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree104
