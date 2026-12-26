import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows324 : Fast.Chunk cfg 324 1 :=
  Fast.Band.valid (r:=2) (k:=37) (s:=1) (by decide +kernel)
theorem rows325 : Fast.Chunk cfg 325 1 :=
  Fast.Band.valid (r:=2) (k:=38) (s:=1) (by decide +kernel)
theorem rows326 : Fast.Chunk cfg 326 1 :=
  Fast.Band.valid (r:=2) (k:=39) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
