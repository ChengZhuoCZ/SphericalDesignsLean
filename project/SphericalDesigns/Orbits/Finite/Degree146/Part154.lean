import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows462 : Fast.Chunk cfg 462 1 :=
  Fast.Band.valid (r:=3) (k:=46) (s:=1) (by decide +kernel)
theorem rows463 : Fast.Chunk cfg 463 1 :=
  Fast.Band.valid (r:=3) (k:=47) (s:=1) (by decide +kernel)
theorem rows464 : Fast.Chunk cfg 464 1 :=
  Fast.Band.valid (r:=3) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
