import SphericalDesigns.Orbits.Finite.Degree146.Inputs

namespace SphericalDesigns.Orbits.Degree146
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows1149 : Fast.Chunk cfg 1149 1 :=
  Fast.Band.valid (r:=10) (k:=40) (s:=1) (by decide +kernel)
theorem rows1150 : Fast.Chunk cfg 1150 1 :=
  Fast.Band.valid (r:=10) (k:=41) (s:=1) (by decide +kernel)
theorem rows1151 : Fast.Chunk cfg 1151 1 :=
  Fast.Band.valid (r:=10) (k:=42) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree146
