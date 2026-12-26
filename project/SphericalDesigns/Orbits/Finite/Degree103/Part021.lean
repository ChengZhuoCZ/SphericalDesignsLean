import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows299 : Fast.Chunk cfg 299 4 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=2) (by decide +kernel)
theorem rows303 : Fast.Chunk cfg 303 5 :=
  Fast.Band.valid (r:=8) (k:=0) (s:=2) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 5 :=
  Fast.Band.valid (r:=8) (k:=10) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
