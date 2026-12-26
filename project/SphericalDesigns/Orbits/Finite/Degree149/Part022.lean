import SphericalDesigns.Orbits.Finite.Degree149.Inputs

namespace SphericalDesigns.Orbits.Degree149
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows132 : Fast.Chunk cfg 132 2 :=
  Fast.Band.valid (r:=1) (k:=116) (s:=2) (by decide +kernel)
theorem rows134 : Fast.Chunk cfg 134 2 :=
  Fast.Band.valid (r:=1) (k:=120) (s:=2) (by decide +kernel)
theorem rows136 : Fast.Chunk cfg 136 2 :=
  Fast.Band.valid (r:=1) (k:=124) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree149
