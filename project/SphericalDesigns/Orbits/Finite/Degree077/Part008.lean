import SphericalDesigns.Orbits.Finite.Degree077.Inputs

namespace SphericalDesigns.Orbits.Degree077
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows197 : Fast.Chunk cfg 197 9 :=
  Fast.Band.valid (r:=6) (k:=18) (s:=2) (by decide +kernel)
theorem rows206 : Fast.Chunk cfg 206 3 :=
  Fast.Band.valid (r:=6) (k:=36) (s:=2) (by decide +kernel)
theorem rows209 : Fast.Chunk cfg 209 9 :=
  Fast.Band.valid (r:=7) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree077
