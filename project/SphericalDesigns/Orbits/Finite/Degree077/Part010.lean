import SphericalDesigns.Orbits.Finite.Degree077.Inputs

namespace SphericalDesigns.Orbits.Degree077
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows242 : Fast.Chunk cfg 242 9 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows251 : Fast.Chunk cfg 251 3 :=
  Fast.Band.valid (r:=9) (k:=18) (s:=2) (by decide +kernel)
theorem rows254 : Fast.Chunk cfg 254 9 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree077
