import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows222 : Fast.Chunk cfg 222 1 :=
  Fast.Band.valid (r:=1) (k:=82) (s:=1) (by decide +kernel)
theorem rows223 : Fast.Chunk cfg 223 1 :=
  Fast.Band.valid (r:=1) (k:=83) (s:=1) (by decide +kernel)
theorem rows224 : Fast.Chunk cfg 224 1 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
