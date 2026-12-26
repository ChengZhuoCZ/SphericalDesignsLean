import SphericalDesigns.Orbits.Finite.Degree150.Inputs

namespace SphericalDesigns.Orbits.Degree150
set_option maxRecDepth 131072
set_option maxHeartbeats 0

theorem rows699 : Fast.Chunk cfg 699 1 :=
  Fast.Band.valid (r:=5) (k:=45) (s:=1) (by decide +kernel)
theorem rows700 : Fast.Chunk cfg 700 1 :=
  Fast.Band.valid (r:=5) (k:=46) (s:=1) (by decide +kernel)
theorem rows701 : Fast.Chunk cfg 701 1 :=
  Fast.Band.valid (r:=5) (k:=47) (s:=1) (by decide +kernel)

end SphericalDesigns.Orbits.Degree150
