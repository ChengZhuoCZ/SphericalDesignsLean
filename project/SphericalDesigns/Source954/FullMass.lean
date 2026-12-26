import SphericalDesigns.Source954.Transforms
import SphericalDesigns.Source954.InputsVerified
namespace SphericalDesigns.Construction.BoxFFT.Mass954
open Latitude.Kernel
def out(s:Bool)(k:Fin 1024):Box:=normOut (Packed.cell (layers s 10) 10 k.val) 1024
theorem full_mass_dft(s:Bool)(k:Fin 1024):Holds B (out s k)
 (Operator.sample (massActual s 4) (massCont s 4) 1024 (k:ℤ)):=by
 apply Packed.apply_stack _ _ (layers s) _ (fun _ hn=>all_butterflies s hn) k
 intro j hj
 cases s <;>exact base_ok _ j hj
#print axioms full_mass_dft
end SphericalDesigns.Construction.BoxFFT.Mass954
