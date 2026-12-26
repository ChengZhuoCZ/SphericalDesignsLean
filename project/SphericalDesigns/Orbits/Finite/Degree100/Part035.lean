import SphericalDesigns.Orbits.Finite.Degree100.Inputs

namespace SphericalDesigns.Orbits.Degree100
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows311 : Fast.Chunk cfg 311 3 :=
  Fast.Band.valid (r:=3) (k:=39) (s:=1) (by decide +kernel)
theorem rows314 : Fast.Chunk cfg 314 3 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=1) (by decide +kernel)
theorem rows317 : Fast.Chunk cfg 317 3 :=
  Fast.Band.valid (r:=3) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree100
