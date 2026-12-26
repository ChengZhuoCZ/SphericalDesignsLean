import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows293 : Fast.Chunk cfg 293 3 :=
  Fast.Band.valid (r:=3) (k:=39) (s:=1) (by decide +kernel)
theorem rows296 : Fast.Chunk cfg 296 3 :=
  Fast.Band.valid (r:=3) (k:=42) (s:=1) (by decide +kernel)
theorem rows299 : Fast.Chunk cfg 299 3 :=
  Fast.Band.valid (r:=3) (k:=45) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
