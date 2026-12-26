import SphericalDesigns.Orbits.Finite.Degree105.Inputs

namespace SphericalDesigns.Orbits.Degree105
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows500 : Fast.Chunk cfg 500 2 :=
  Fast.Band.valid (r:=11) (k:=56) (s:=2) (by decide +kernel)
theorem rows502 : Fast.Chunk cfg 502 1 :=
  Fast.Band.valid (r:=11) (k:=60) (s:=2) (by decide +kernel)
theorem rows503 : Fast.Chunk cfg 503 2 :=
  Fast.Band.valid (r:=12) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree105
