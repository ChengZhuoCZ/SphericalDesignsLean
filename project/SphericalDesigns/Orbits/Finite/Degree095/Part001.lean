import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows18 : Fast.Chunk cfg 18 6 :=
  Fast.Band.valid (r:=0) (k:=38) (s:=2) (by decide +kernel)
theorem rows24 : Fast.Chunk cfg 24 6 :=
  Fast.Band.valid (r:=0) (k:=50) (s:=2) (by decide +kernel)
theorem rows30 : Fast.Chunk cfg 30 6 :=
  Fast.Band.valid (r:=0) (k:=62) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
