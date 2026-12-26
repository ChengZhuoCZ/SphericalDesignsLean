import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows417 : Fast.Chunk cfg 417 3 :=
  Fast.Band.valid (r:=5) (k:=33) (s:=1) (by decide +kernel)
theorem rows420 : Fast.Chunk cfg 420 3 :=
  Fast.Band.valid (r:=5) (k:=36) (s:=1) (by decide +kernel)
theorem rows423 : Fast.Chunk cfg 423 3 :=
  Fast.Band.valid (r:=5) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
