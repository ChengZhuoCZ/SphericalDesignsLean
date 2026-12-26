import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows353 : Fast.Chunk cfg 353 3 :=
  Fast.Band.valid (r:=8) (k:=36) (s:=2) (by decide +kernel)
theorem rows356 : Fast.Chunk cfg 356 3 :=
  Fast.Band.valid (r:=8) (k:=42) (s:=2) (by decide +kernel)
theorem rows359 : Fast.Chunk cfg 359 3 :=
  Fast.Band.valid (r:=8) (k:=48) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
