import SphericalDesigns.Orbits.Finite.Degree138.Inputs

namespace SphericalDesigns.Orbits.Degree138
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows303 : Fast.Chunk cfg 303 1 :=
  Fast.Band.valid (r:=2) (k:=36) (s:=1) (by decide +kernel)
theorem rows304 : Fast.Chunk cfg 304 1 :=
  Fast.Band.valid (r:=2) (k:=37) (s:=1) (by decide +kernel)
theorem rows305 : Fast.Chunk cfg 305 1 :=
  Fast.Band.valid (r:=2) (k:=38) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree138
