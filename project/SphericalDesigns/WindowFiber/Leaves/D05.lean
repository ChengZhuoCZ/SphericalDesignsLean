import SphericalDesigns.WindowFiber.Cert
namespace SphericalDesigns.Wind
set_option maxRecDepth 32768
set_option maxHeartbeats 0
theorem leafD20: passDiag (diagBox 20)=true:=by decide +kernel
theorem leafD21: passDiag (diagBox 21)=true:=by decide +kernel
theorem leafD22: passDiag (diagBox 22)=true:=by decide +kernel
theorem leafD23: passDiag (diagBox 23)=true:=by decide +kernel
end SphericalDesigns.Wind
