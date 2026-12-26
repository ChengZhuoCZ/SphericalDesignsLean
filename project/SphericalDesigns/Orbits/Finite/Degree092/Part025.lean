import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows222 : Fast.Chunk cfg 222 3 :=
  Fast.Band.valid (r:=2) (k:=45) (s:=1) (by decide +kernel)
theorem rows225 : Fast.Chunk cfg 225 3 :=
  Fast.Band.valid (r:=2) (k:=48) (s:=1) (by decide +kernel)
theorem rows228 : Fast.Chunk cfg 228 3 :=
  Fast.Band.valid (r:=2) (k:=51) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
