import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows83 : Fast.Chunk cfg 83 4 :=
  Fast.Band.valid (r:=1) (k:=56) (s:=2) (by decide +kernel)
theorem rows87 : Fast.Chunk cfg 87 4 :=
  Fast.Band.valid (r:=1) (k:=64) (s:=2) (by decide +kernel)
theorem rows91 : Fast.Chunk cfg 91 4 :=
  Fast.Band.valid (r:=1) (k:=72) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
