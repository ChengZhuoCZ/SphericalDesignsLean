import SphericalDesigns.Orbits.Finite.Degree095.Inputs

namespace SphericalDesigns.Orbits.Degree095
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows287 : Fast.Chunk cfg 287 6 :=
  Fast.Band.valid (r:=9) (k:=0) (s:=2) (by decide +kernel)
theorem rows293 : Fast.Chunk cfg 293 6 :=
  Fast.Band.valid (r:=9) (k:=12) (s:=2) (by decide +kernel)
theorem rows299 : Fast.Chunk cfg 299 6 :=
  Fast.Band.valid (r:=10) (k:=0) (s:=2) (by decide +kernel)

end SphericalDesigns.Orbits.Degree095
