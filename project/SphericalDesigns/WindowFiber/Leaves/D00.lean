import SphericalDesigns.WindowFiber.Cert
namespace SphericalDesigns.Wind
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem leafD00: passDiag (diagBox 0)=true:=by decide +kernel
theorem leafD01: passDiag (diagBox 1)=true:=by decide +kernel
theorem leafD02: passDiag (diagBox 2)=true:=by decide +kernel
theorem leafD03: passDiag (diagBox 3)=true:=by decide +kernel
end SphericalDesigns.Wind
