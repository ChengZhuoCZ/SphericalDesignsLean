import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows223 : Fast.Chunk cfg 223 4 :=
  Fast.Band.valid (r:=5) (k:=48) (s:=2) (by decide +kernel)
theorem rows227 : Fast.Chunk cfg 227 6 :=
  Fast.Band.valid (r:=6) (k:=0) (s:=2) (by decide +kernel)
theorem rows233 : Fast.Chunk cfg 233 6 :=
  Fast.Band.valid (r:=6) (k:=12) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
