import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows370 : Fast.Chunk cfg 370 3 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=2) (by decide +kernel)
theorem rows373 : Fast.Chunk cfg 373 3 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)
theorem rows376 : Fast.Chunk cfg 376 3 :=
  Fast.Band.valid (r:=7) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
