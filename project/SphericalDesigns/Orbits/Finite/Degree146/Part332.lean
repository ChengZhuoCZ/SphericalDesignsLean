import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows996 : Fast.Chunk cfg 996 1 :=
  Fast.Band.valid (r:=8) (k:=45) (s:=1) (by decide +kernel)
theorem rows997 : Fast.Chunk cfg 997 1 :=
  Fast.Band.valid (r:=8) (k:=46) (s:=1) (by decide +kernel)
theorem rows998 : Fast.Chunk cfg 998 1 :=
  Fast.Band.valid (r:=8) (k:=47) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
