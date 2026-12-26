import SphericalDesigns.Orbits.Finite.Degree114.Inputs

namespace SphericalDesigns.Orbits.Degree114
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows42 : Fast.Chunk cfg 42 2 :=
  Fast.Band.valid (r:=0) (k:=43) (s:=1) (by decide +kernel)
theorem rows44 : Fast.Chunk cfg 44 2 :=
  Fast.Band.valid (r:=0) (k:=45) (s:=1) (by decide +kernel)
theorem rows46 : Fast.Chunk cfg 46 2 :=
  Fast.Band.valid (r:=0) (k:=47) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree114
