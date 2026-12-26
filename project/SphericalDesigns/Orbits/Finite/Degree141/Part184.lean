import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows552 : Fast.Chunk cfg 552 1 :=
  Fast.Band.valid (r:=8) (k:=82) (s:=2) (by decide +kernel)
theorem rows553 : Fast.Chunk cfg 553 1 :=
  Fast.Band.valid (r:=8) (k:=84) (s:=2) (by decide +kernel)
theorem rows554 : Fast.Chunk cfg 554 1 :=
  Fast.Band.valid (r:=8) (k:=86) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
