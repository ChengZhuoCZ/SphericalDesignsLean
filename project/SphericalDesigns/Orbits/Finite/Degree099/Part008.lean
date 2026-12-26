import SphericalDesigns.Orbits.Finite.Degree099.Inputs

namespace SphericalDesigns.Orbits.Degree099
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows162 : Fast.Chunk cfg 162 7 :=
  Fast.Band.valid (r:=3) (k:=56) (s:=2) (by decide +kernel)
theorem rows169 : Fast.Chunk cfg 169 7 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)
theorem rows176 : Fast.Chunk cfg 176 7 :=
  Fast.Band.valid (r:=4) (k:=14) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree099
