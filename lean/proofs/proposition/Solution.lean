-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Measurements.BroadcastingChannelExtremaRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  simpa only [wishpool_target_prop, MitraBroadcastingExtrema.IsPOVM,
    MitraBroadcastingExtrema.IsDensity, MitraBroadcastingExtrema.IsChannel,
    MitraBroadcastingExtrema.Broadcasts, MitraBroadcastingExtrema.Nondisturbing,
    MitraBroadcastingExtrema.ConstructedFrom, MitraBroadcastingExtrema.HasHighest,
    MitraBroadcastingExtrema.HasLowest,
    D5.S3.Quantum.Measurements.BroadcastingChannelExtremaRefutation.claim,
    D5.S3.Quantum.Measurements.BroadcastingChannelExtremaRefutation.HasHighest,
    D5.S3.Quantum.Measurements.BroadcastingChannelExtremaRefutation.HasLowest,
    D5.S3.Quantum.Measurements.BroadcastingChannelExtremaRefutation.ConstructedFrom,
    D5.S3.Quantum.Measurements.BroadcastingChannelExtremaRefutation.Broadcasts,
    D5.S3.Quantum.Measurements.BroadcastingChannelExtremaRefutation.Nondisturbing,
    D5.S3.Quantum.Measurements.BroadcastingChannelExtremaRefutation.IsChannel,
    D5.S3.Quantum.QuantumChannels.ConcealmentKernelNecessityRefutation.IsPOVM,
    D5.S3.Quantum.Information.SLDSpectralEnergy.IsDensity,
    D5.S3.Quantum.Foundation.FiniteKrausChannel.PhyslibLeaf.MatrixMap.of_kraus,
    LinearMap.sum_apply, LinearMap.coe_mk, AddHom.coe_mk] using
    D5.S3.Quantum.Measurements.BroadcastingChannelExtremaRefutation.result
