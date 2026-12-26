import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows324 : Fast.Chunk cfg 324 1 :=
  Fast.Band.valid (r:=2) (k:=39) (s:=1) (by decide +kernel)
theorem rows325 : Fast.Chunk cfg 325 1 :=
  Fast.Band.valid (r:=2) (k:=40) (s:=1) (by decide +kernel)
theorem rows326 : Fast.Chunk cfg 326 1 :=
  Fast.Band.valid (r:=2) (k:=41) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
