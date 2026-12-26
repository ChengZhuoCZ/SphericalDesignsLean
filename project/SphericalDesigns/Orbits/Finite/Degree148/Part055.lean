import SphericalDesigns.Orbits.Finite.Degree148.Inputs

namespace SphericalDesigns.Orbits.Degree148
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows165 : Fast.Chunk cfg 165 1 :=
  Fast.Band.valid (r:=1) (k:=17) (s:=1) (by decide +kernel)
theorem rows166 : Fast.Chunk cfg 166 1 :=
  Fast.Band.valid (r:=1) (k:=18) (s:=1) (by decide +kernel)
theorem rows167 : Fast.Chunk cfg 167 1 :=
  Fast.Band.valid (r:=1) (k:=19) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree148
