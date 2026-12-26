import SphericalDesigns.Orbits.Finite.Degree080.Inputs

namespace SphericalDesigns.Orbits.Degree080
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows200 : Fast.Chunk cfg 200 7 :=
  Fast.Band.valid (r:=2) (k:=49) (s:=1) (by decide +kernel)
theorem rows207 : Fast.Chunk cfg 207 5 :=
  Fast.Band.valid (r:=2) (k:=56) (s:=1) (by decide +kernel)
theorem rows212 : Fast.Chunk cfg 212 7 :=
  Fast.Band.valid (r:=3) (k:=0) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree080
