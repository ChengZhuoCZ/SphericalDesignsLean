import SphericalDesigns.Orbits.Finite.Degree140.Inputs

namespace SphericalDesigns.Orbits.Degree140
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows123 : Fast.Chunk cfg 123 1 :=
  Fast.Band.valid (r:=0) (k:=124) (s:=1) (by decide +kernel)
theorem rows124 : Fast.Chunk cfg 124 1 :=
  Fast.Band.valid (r:=0) (k:=125) (s:=1) (by decide +kernel)
theorem rows125 : Fast.Chunk cfg 125 1 :=
  Fast.Band.valid (r:=0) (k:=126) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree140
