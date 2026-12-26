import SphericalDesigns.Orbits.Finite.Degree119.Inputs

namespace SphericalDesigns.Orbits.Degree119
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows304 : Fast.Chunk cfg 304 4 :=
  Fast.Band.valid (r:=6) (k:=40) (s:=2) (by decide +kernel)
theorem rows308 : Fast.Chunk cfg 308 4 :=
  Fast.Band.valid (r:=6) (k:=48) (s:=2) (by decide +kernel)
theorem rows312 : Fast.Chunk cfg 312 2 :=
  Fast.Band.valid (r:=6) (k:=56) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree119
