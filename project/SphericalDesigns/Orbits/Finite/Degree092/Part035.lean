import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows311 : Fast.Chunk cfg 311 3 :=
  Fast.Band.valid (r:=3) (k:=57) (s:=1) (by decide +kernel)
theorem rows314 : Fast.Chunk cfg 314 3 :=
  Fast.Band.valid (r:=3) (k:=60) (s:=1) (by decide +kernel)
theorem rows317 : Fast.Chunk cfg 317 3 :=
  Fast.Band.valid (r:=3) (k:=63) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
