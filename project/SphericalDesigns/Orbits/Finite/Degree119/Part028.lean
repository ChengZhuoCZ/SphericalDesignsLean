import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows326 : Fast.Chunk cfg 326 4 :=
  Fast.Band.valid (r:=7) (k:=24) (s:=2) (by decide +kernel)
theorem rows330 : Fast.Chunk cfg 330 4 :=
  Fast.Band.valid (r:=7) (k:=32) (s:=2) (by decide +kernel)
theorem rows334 : Fast.Chunk cfg 334 4 :=
  Fast.Band.valid (r:=7) (k:=40) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
