import SphericalDesigns.Orbits.Finite.Degree108.Inputs

namespace SphericalDesigns.Orbits.Degree108
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows500 : Fast.Chunk cfg 500 2 :=
  Fast.Band.valid (r:=5) (k:=56) (s:=1) (by decide +kernel)
theorem rows502 : Fast.Chunk cfg 502 1 :=
  Fast.Band.valid (r:=5) (k:=58) (s:=1) (by decide +kernel)
theorem rows503 : Fast.Chunk cfg 503 2 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree108
