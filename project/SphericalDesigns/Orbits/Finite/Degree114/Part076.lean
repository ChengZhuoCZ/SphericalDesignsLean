import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows453 : Fast.Chunk cfg 453 2 :=
  Fast.Band.valid (r:=4) (k:=42) (s:=1) (by decide +kernel)
theorem rows455 : Fast.Chunk cfg 455 2 :=
  Fast.Band.valid (r:=4) (k:=44) (s:=1) (by decide +kernel)
theorem rows457 : Fast.Chunk cfg 457 2 :=
  Fast.Band.valid (r:=4) (k:=46) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
