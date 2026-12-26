import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows333 : Fast.Chunk cfg 333 1 :=
  Fast.Band.valid (r:=2) (k:=42) (s:=1) (by decide +kernel)
theorem rows334 : Fast.Chunk cfg 334 1 :=
  Fast.Band.valid (r:=2) (k:=43) (s:=1) (by decide +kernel)
theorem rows335 : Fast.Chunk cfg 335 1 :=
  Fast.Band.valid (r:=2) (k:=44) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
