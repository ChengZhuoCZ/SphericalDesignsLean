import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows45 : Fast.Chunk cfg 45 1 :=
  Fast.Band.valid (r:=0) (k:=46) (s:=1) (by decide +kernel)
theorem rows46 : Fast.Chunk cfg 46 1 :=
  Fast.Band.valid (r:=0) (k:=47) (s:=1) (by decide +kernel)
theorem rows47 : Fast.Chunk cfg 47 1 :=
  Fast.Band.valid (r:=0) (k:=48) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
