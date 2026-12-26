import SphericalDesigns.Orbits.Finite.Degree141.Inputs

namespace SphericalDesigns.Orbits.Degree141
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows324 : Fast.Chunk cfg 324 1 :=
  Fast.Band.valid (r:=4) (k:=106) (s:=2) (by decide +kernel)
theorem rows325 : Fast.Chunk cfg 325 1 :=
  Fast.Band.valid (r:=4) (k:=108) (s:=2) (by decide +kernel)
theorem rows326 : Fast.Chunk cfg 326 1 :=
  Fast.Band.valid (r:=4) (k:=110) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree141
