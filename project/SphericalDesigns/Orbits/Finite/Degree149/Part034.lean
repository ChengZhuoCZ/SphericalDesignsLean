import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows204 : Fast.Chunk cfg 204 2 :=
  Fast.Band.valid (r:=2) (k:=120) (s:=2) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 2 :=
  Fast.Band.valid (r:=2) (k:=124) (s:=2) (by decide +kernel)
theorem rows208 : Fast.Chunk cfg 208 1 :=
  Fast.Band.valid (r:=2) (k:=128) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
