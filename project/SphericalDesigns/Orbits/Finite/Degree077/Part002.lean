import SphericalDesigns.Orbits.Finite.Degree077.Inputs

namespace SphericalDesigns.Orbits.Degree077
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows47 : Fast.Chunk cfg 47 9 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=2) (by decide +kernel)
theorem rows56 : Fast.Chunk cfg 56 9 :=
  Fast.Band.valid (r:=1) (k:=36) (s:=2) (by decide +kernel)
theorem rows65 : Fast.Chunk cfg 65 9 :=
  Fast.Band.valid (r:=1) (k:=54) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree077
