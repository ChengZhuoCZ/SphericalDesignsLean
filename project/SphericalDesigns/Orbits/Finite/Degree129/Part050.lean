import SphericalDesigns.Orbits.Finite.Degree129.Inputs

namespace SphericalDesigns.Orbits.Degree129
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows439 : Fast.Chunk cfg 439 3 :=
  Fast.Band.valid (r:=11) (k:=0) (s:=2) (by decide +kernel)
theorem rows442 : Fast.Chunk cfg 442 3 :=
  Fast.Band.valid (r:=11) (k:=6) (s:=2) (by decide +kernel)
theorem rows445 : Fast.Chunk cfg 445 3 :=
  Fast.Band.valid (r:=11) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree129
