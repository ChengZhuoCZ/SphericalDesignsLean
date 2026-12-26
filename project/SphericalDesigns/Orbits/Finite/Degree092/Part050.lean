import SphericalDesigns.Orbits.Finite.Degree092.Inputs

namespace SphericalDesigns.Orbits.Degree092
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows443 : Fast.Chunk cfg 443 3 :=
  Fast.Band.valid (r:=6) (k:=6) (s:=1) (by decide +kernel)
theorem rows446 : Fast.Chunk cfg 446 3 :=
  Fast.Band.valid (r:=6) (k:=9) (s:=1) (by decide +kernel)
theorem rows449 : Fast.Chunk cfg 449 3 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree092
