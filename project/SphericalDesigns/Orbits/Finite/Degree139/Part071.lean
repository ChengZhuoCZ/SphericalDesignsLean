import SphericalDesigns.Orbits.Finite.Degree139.Inputs

namespace SphericalDesigns.Orbits.Degree139
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows421 : Fast.Chunk cfg 421 2 :=
  Fast.Band.valid (r:=8) (k:=4) (s:=2) (by decide +kernel)
theorem rows423 : Fast.Chunk cfg 423 2 :=
  Fast.Band.valid (r:=8) (k:=8) (s:=2) (by decide +kernel)
theorem rows425 : Fast.Chunk cfg 425 2 :=
  Fast.Band.valid (r:=8) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree139
