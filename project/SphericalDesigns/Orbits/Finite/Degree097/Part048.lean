import SphericalDesigns.Orbits.Finite.Degree097.Inputs

namespace SphericalDesigns.Orbits.Degree097
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows423 : Fast.Chunk cfg 423 3 :=
  Fast.Band.valid (r:=10) (k:=48) (s:=2) (by decide +kernel)
theorem rows426 : Fast.Chunk cfg 426 2 :=
  Fast.Band.valid (r:=10) (k:=54) (s:=2) (by decide +kernel)
theorem rows428 : Fast.Chunk cfg 428 3 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree097
