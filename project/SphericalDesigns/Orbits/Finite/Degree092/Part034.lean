import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows302 : Fast.Chunk cfg 302 3 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=1) (by decide +kernel)
theorem rows305 : Fast.Chunk cfg 305 3 :=
  Fast.Band.valid (r:=3) (k:=51) (s:=1) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 3 :=
  Fast.Band.valid (r:=3) (k:=54) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
