import SphericalDesigns.Orbits.Finite.Degree121.Inputs

namespace SphericalDesigns.Orbits.Degree121
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows27 : Fast.Chunk cfg 27 1 :=
  Fast.Band.valid (r:=0) (k:=56) (s:=2) (by decide +kernel)
theorem rows28 : Fast.Chunk cfg 28 1 :=
  Fast.Band.valid (r:=0) (k:=58) (s:=2) (by decide +kernel)
theorem rows29 : Fast.Chunk cfg 29 1 :=
  Fast.Band.valid (r:=0) (k:=60) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree121
