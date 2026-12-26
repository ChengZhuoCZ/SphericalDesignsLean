import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows303 : Fast.Chunk cfg 303 1 :=
  Fast.Band.valid (r:=2) (k:=18) (s:=1) (by decide +kernel)
theorem rows304 : Fast.Chunk cfg 304 1 :=
  Fast.Band.valid (r:=2) (k:=19) (s:=1) (by decide +kernel)
theorem rows305 : Fast.Chunk cfg 305 1 :=
  Fast.Band.valid (r:=2) (k:=20) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
