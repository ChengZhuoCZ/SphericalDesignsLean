import SphericalDesigns.Orbits.Finite.Degree133.Inputs

namespace SphericalDesigns.Orbits.Degree133
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1083 : Fast.Chunk cfg 1083 1 :=
  Fast.Band.valid (r:=25) (k:=18) (s:=2) (by decide +kernel)
theorem rows1084 : Fast.Chunk cfg 1084 1 :=
  Fast.Band.valid (r:=25) (k:=20) (s:=2) (by decide +kernel)
theorem rows1085 : Fast.Chunk cfg 1085 1 :=
  Fast.Band.valid (r:=25) (k:=22) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree133
