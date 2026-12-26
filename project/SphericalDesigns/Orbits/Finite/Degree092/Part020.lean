import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows177 : Fast.Chunk cfg 177 3 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=1) (by decide +kernel)
theorem rows180 : Fast.Chunk cfg 180 3 :=
  Fast.Band.valid (r:=2) (k:=3) (s:=1) (by decide +kernel)
theorem rows183 : Fast.Chunk cfg 183 3 :=
  Fast.Band.valid (r:=2) (k:=6) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
