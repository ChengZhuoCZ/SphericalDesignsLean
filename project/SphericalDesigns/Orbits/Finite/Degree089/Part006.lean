import SphericalDesigns.Orbits.Finite.Degree089.Inputs

namespace SphericalDesigns.Orbits.Degree089
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows169 : Fast.Chunk cfg 169 5 :=
  Fast.Band.valid (r:=4) (k:=40) (s:=2) (by decide +kernel)
theorem rows174 : Fast.Chunk cfg 174 10 :=
  Fast.Band.valid (r:=5) (k:=0) (s:=2) (by decide +kernel)
theorem rows184 : Fast.Chunk cfg 184 10 :=
  Fast.Band.valid (r:=5) (k:=20) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree089
