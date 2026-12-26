import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 7 3) 0 16=857047217:=by decide +kernel
private theorem chunk1 : slice (capTerm 7 3) 16 16=9707142238:=by decide +kernel
private theorem chunk2 : slice (capTerm 7 3) 32 16=77195620645:=by decide +kernel
private theorem chunk3 : slice (capTerm 7 3) 48 16=2609151619574:=by decide +kernel
private theorem chunk4 : slice (capTerm 7 3) 64 16=258786960358388:=by decide +kernel
private theorem chunk5 : slice (capTerm 7 3) 80 16=27954480285728993:=by decide +kernel
private theorem chunk6 : slice (capTerm 7 3) 96 16=106744587589338972:=by decide +kernel
private theorem chunk7 : slice (capTerm 7 3) 112 16=104976531417078348:=by decide +kernel
private theorem chunk8 : slice (capTerm 7 3) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 7 3) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 7 3) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 7 3) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 7 3) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 7 3) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 7 3) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 7 3) 240 10=0:=by decide +kernel
theorem P07C03:Stripe (ineqCap 7) 3 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
