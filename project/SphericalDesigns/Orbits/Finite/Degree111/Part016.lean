import SphericalDesigns.Orbits.Finite.Degree111.Inputs

namespace SphericalDesigns.Orbits.Degree111
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows191 : Fast.Chunk cfg 191 4 :=
  Fast.Band.valid (r:=3) (k:=72) (s:=2) (by decide +kernel)
theorem rows195 : Fast.Chunk cfg 195 4 :=
  Fast.Band.valid (r:=3) (k:=80) (s:=2) (by decide +kernel)
theorem rows199 : Fast.Chunk cfg 199 4 :=
  Fast.Band.valid (r:=4) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree111
