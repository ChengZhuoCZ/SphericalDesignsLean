import SphericalDesigns.Orbits.Finite.Degree103.Inputs

namespace SphericalDesigns.Orbits.Degree103
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows86 : Fast.Chunk cfg 86 5 :=
  Fast.Band.valid (r:=1) (k:=70) (s:=2) (by decide +kernel)
theorem rows91 : Fast.Chunk cfg 91 5 :=
  Fast.Band.valid (r:=1) (k:=80) (s:=2) (by decide +kernel)
theorem rows96 : Fast.Chunk cfg 96 3 :=
  Fast.Band.valid (r:=1) (k:=90) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree103
