import SphericalDesigns.Orbits.Finite.Degree077.Inputs

namespace SphericalDesigns.Orbits.Degree077
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows27 : Fast.Chunk cfg 27 9 :=
  Fast.Band.valid (r:=0) (k:=56) (s:=2) (by decide +kernel)
theorem rows36 : Fast.Chunk cfg 36 2 :=
  Fast.Band.valid (r:=0) (k:=74) (s:=2) (by decide +kernel)
theorem rows38 : Fast.Chunk cfg 38 9 :=
  Fast.Band.valid (r:=1) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree077
