import SphericalDesigns.Box954.Zones
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
set_option maxRecDepth 65536
set_option maxHeartbeats 3000000
def Stripe(P:Nat→Prop)(start len:Nat):Prop:=∀i:Fin len,P (start+i.val)
theorem Stripe.join{P:Nat→Prop}{start a b:Nat}(x:Stripe P start a)(y:Stripe P (start+a) b):Stripe P start (a+b):=by
 intro i;by_cases hi:i.val<a
 · exact x ⟨i.val,hi⟩
 · have h:=y ⟨i.val-a,by omega⟩
   simpa only[show start+a+(i.val-a)=start+i.val by omega] using h
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert
