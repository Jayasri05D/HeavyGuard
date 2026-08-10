class WaterSampleRequest {
  final double lead;
  final double cadmium;
  final double arsenic;
  final double mercury;
  final double chromium;
  final double nickel;

  WaterSampleRequest({
    required this.lead,
    required this.cadmium,
    required this.arsenic,
    required this.mercury,
    required this.chromium,
    required this.nickel,
  });

  Map<String, dynamic> toJson() {
    return {
      "lead": lead,
      "cadmium": cadmium,
      "arsenic": arsenic,
      "mercury": mercury,
      "chromium": chromium,
      "nickel": nickel,
    };
  }
}