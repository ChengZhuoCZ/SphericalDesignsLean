import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows144 : Fast.Chunk cfg 144 1 :=
  Fast.Band.valid (r:=0) (k:=145) (s:=1) (by decide +kernel)
theorem rows145 : Fast.Chunk cfg 145 1 :=
  Fast.Band.valid (r:=0) (k:=146) (s:=1) (by decide +kernel)
theorem rows146 : Fast.Chunk cfg 146 1 :=
  Fast.Band.valid (r:=0) (k:=147) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
