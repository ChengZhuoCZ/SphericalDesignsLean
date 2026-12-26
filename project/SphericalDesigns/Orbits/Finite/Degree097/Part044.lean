import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows389 : Fast.Chunk cfg 389 3 :=
  Fast.Band.valid (r:=9) (k:=42) (s:=2) (by decide +kernel)
theorem rows392 : Fast.Chunk cfg 392 3 :=
  Fast.Band.valid (r:=9) (k:=48) (s:=2) (by decide +kernel)
theorem rows395 : Fast.Chunk cfg 395 3 :=
  Fast.Band.valid (r:=9) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
