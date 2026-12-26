import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows89 : Fast.Chunk cfg 89 2 :=
  Fast.Band.valid (r:=1) (k:=84) (s:=2) (by decide +kernel)
theorem rows91 : Fast.Chunk cfg 91 6 :=
  Fast.Band.valid (r:=2) (k:=0) (s:=2) (by decide +kernel)
theorem rows97 : Fast.Chunk cfg 97 6 :=
  Fast.Band.valid (r:=2) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
