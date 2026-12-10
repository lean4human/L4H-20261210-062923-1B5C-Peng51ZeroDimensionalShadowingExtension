-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Topology.Shadowing.FreeFibreBoundary

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, PengShadowing.HasShadowing, PengShadowing.PseudoOrbit,
    PengShadowing.Shadows, D5.S1.Dynamics.Shadowing.FreeFibreBoundary.claim,
    D5.S1.Dynamics.Shadowing.HasShadowing, D5.S1.Dynamics.Shadowing.PseudoOrbit,
    D5.S1.Dynamics.Shadowing.Shadows] using
    D5.S1.Dynamics.Shadowing.FreeFibreBoundary.result
