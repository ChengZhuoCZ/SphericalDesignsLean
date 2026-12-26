import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows180 : Fast.Chunk cfg 180 1 :=
  Fast.Band.valid (r:=2) (k:=82) (s:=2) (by decide +kernel)
theorem rows181 : Fast.Chunk cfg 181 1 :=
  Fast.Band.valid (r:=2) (k:=84) (s:=2) (by decide +kernel)
theorem rows182 : Fast.Chunk cfg 182 1 :=
  Fast.Band.valid (r:=2) (k:=86) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
