import SphericalDesigns.Orbits.Finite.Degree093.Inputs

namespace SphericalDesigns.Orbits.Degree093
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows307 : Fast.Chunk cfg 307 3 :=
  Fast.Band.valid (r:=7) (k:=42) (s:=2) (by decide +kernel)
theorem rows310 : Fast.Chunk cfg 310 3 :=
  Fast.Band.valid (r:=7) (k:=48) (s:=2) (by decide +kernel)
theorem rows313 : Fast.Chunk cfg 313 3 :=
  Fast.Band.valid (r:=7) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree093
