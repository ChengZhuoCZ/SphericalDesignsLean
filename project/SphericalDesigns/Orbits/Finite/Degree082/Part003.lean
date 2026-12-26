import SphericalDesigns.Orbits.Finite.Degree082.Inputs

namespace SphericalDesigns.Orbits.Degree082
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows45 : Fast.Chunk cfg 45 5 :=
  Fast.Band.valid (r:=0) (k:=46) (s:=1) (by decide +kernel)
theorem rows50 : Fast.Chunk cfg 50 5 :=
  Fast.Band.valid (r:=0) (k:=51) (s:=1) (by decide +kernel)
theorem rows55 : Fast.Chunk cfg 55 5 :=
  Fast.Band.valid (r:=0) (k:=56) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree082
