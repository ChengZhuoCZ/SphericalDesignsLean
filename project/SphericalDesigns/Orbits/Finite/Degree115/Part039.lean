import SphericalDesigns.Orbits.Finite.Degree115.Inputs

namespace SphericalDesigns.Orbits.Degree115
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows441 : Fast.Chunk cfg 441 4 :=
  Fast.Band.valid (r:=13) (k:=0) (s:=2) (by decide +kernel)
theorem rows445 : Fast.Chunk cfg 445 2 :=
  Fast.Band.valid (r:=13) (k:=8) (s:=2) (by decide +kernel)
theorem rows447 : Fast.Chunk cfg 447 2 :=
  Fast.Band.valid (r:=14) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree115
