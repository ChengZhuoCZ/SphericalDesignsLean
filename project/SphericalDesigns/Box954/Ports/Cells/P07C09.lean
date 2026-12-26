import SphericalDesigns.Box954.Ports.Chunk
namespace SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
set_option maxHeartbeats 0
set_option maxRecDepth 8000
private theorem chunk0 : slice (capTerm 7 9) 0 16=14077:=by decide +kernel
private theorem chunk1 : slice (capTerm 7 9) 16 16=143654:=by decide +kernel
private theorem chunk2 : slice (capTerm 7 9) 32 16=1033647:=by decide +kernel
private theorem chunk3 : slice (capTerm 7 9) 48 16=29882976:=by decide +kernel
private theorem chunk4 : slice (capTerm 7 9) 64 16=2311217766:=by decide +kernel
private theorem chunk5 : slice (capTerm 7 9) 80 16=243265072089:=by decide +kernel
private theorem chunk6 : slice (capTerm 7 9) 96 16=1164095339232:=by decide +kernel
private theorem chunk7 : slice (capTerm 7 9) 112 16=1376994851686:=by decide +kernel
private theorem chunk8 : slice (capTerm 7 9) 128 16=0:=by decide +kernel
private theorem chunk9 : slice (capTerm 7 9) 144 16=0:=by decide +kernel
private theorem chunk10 : slice (capTerm 7 9) 160 16=0:=by decide +kernel
private theorem chunk11 : slice (capTerm 7 9) 176 16=0:=by decide +kernel
private theorem chunk12 : slice (capTerm 7 9) 192 16=0:=by decide +kernel
private theorem chunk13 : slice (capTerm 7 9) 208 16=0:=by decide +kernel
private theorem chunk14 : slice (capTerm 7 9) 224 16=0:=by decide +kernel
private theorem chunk15 : slice (capTerm 7 9) 240 10=0:=by decide +kernel
theorem P07C09:Stripe (ineqCap 7) 9 1:=by
 intro i
 have eq:i.val=0:=by omega
 rw[eq,Nat.add_zero];unfold ineqCap;rw[cap_source]
 exact ((slice_merge (slice_merge (slice_merge (slice_merge chunk0 chunk1) (slice_merge chunk2 chunk3)) (slice_merge (slice_merge chunk4 chunk5) (slice_merge chunk6 chunk7))) (slice_merge (slice_merge (slice_merge chunk8 chunk9) (slice_merge chunk10 chunk11)) (slice_merge (slice_merge chunk12 chunk13) (slice_merge chunk14 chunk15))))).trans (by decide +kernel)
end SphericalDesigns.Construction.Latitude.PhysicalMass954.BoxCert.PortCheck
